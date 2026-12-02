package io.github.rknell.pattayaafterhours;

import android.Manifest;
import android.app.Activity;
import android.app.AlarmManager;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.SystemClock;

import org.godotengine.godot.Godot;
import org.godotengine.godot.plugin.GodotPlugin;
import org.godotengine.godot.plugin.UsedByGodot;

public final class AfkNotice extends GodotPlugin {
    private static final String CHANNEL = "afk_reminders";
    private static final String DEADLINE = "deadline";
    private static final int NOTICE_ID = 701;
    private static final int FLAGS = PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT;

    public AfkNotice(Godot godot) {
        super(godot);
    }

    @Override
    public String getPluginName() {
        return "AfkNotice";
    }

    @UsedByGodot
    public void request_permission() {
        Activity activity = getActivity();
        if (activity == null || Build.VERSION.SDK_INT < 33) return;
        activity.runOnUiThread(() -> {
            SharedPreferences prefs = preferences(activity);
            if (prefs.getBoolean("asked", false)) return;
            prefs.edit().putBoolean("asked", true).apply();
            getGodot().requestPermission(Manifest.permission.POST_NOTIFICATIONS);
        });
    }

    @UsedByGodot
    public void schedule(int seconds) {
        Activity activity = getActivity();
        if (activity == null) return;
        activity.runOnUiThread(() -> {
            NotificationManager notifications = activity.getSystemService(NotificationManager.class);
            if (!notifications.areNotificationsEnabled()) return;
            long deadline = SystemClock.elapsedRealtime() + seconds * 1000L;
            preferences(activity).edit().putLong(DEADLINE, deadline).apply();
            if (seconds == 0) {
                deliver(activity, deadline);
            } else {
                Intent intent = new Intent(activity, Receiver.class).putExtra(DEADLINE, deadline);
                PendingIntent reminder = PendingIntent.getBroadcast(activity, NOTICE_ID, intent, FLAGS);
                activity.getSystemService(AlarmManager.class)
                    .setAndAllowWhileIdle(AlarmManager.ELAPSED_REALTIME_WAKEUP, deadline, reminder);
            }
        });
    }

    @UsedByGodot
    public void cancel() {
        Activity activity = getActivity();
        if (activity == null) return;
        activity.runOnUiThread(() -> {
            preferences(activity).edit().remove(DEADLINE).apply();
            PendingIntent reminder = PendingIntent.getBroadcast(activity, NOTICE_ID,
                new Intent(activity, Receiver.class), PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_NO_CREATE);
            if (reminder != null) reminder.cancel();
            activity.getSystemService(NotificationManager.class).cancel(NOTICE_ID);
        });
    }

    private static SharedPreferences preferences(Context context) {
        return context.getSharedPreferences(CHANNEL, Context.MODE_PRIVATE);
    }

    private static void deliver(Context context, long deadline) {
        SharedPreferences prefs = preferences(context);
        if (deadline < 0 || prefs.getLong(DEADLINE, -1) != deadline) return;
        prefs.edit().remove(DEADLINE).apply();
        NotificationManager notifications = context.getSystemService(NotificationManager.class);
        if (!notifications.areNotificationsEnabled()) return;
        Intent launchIntent = context.getPackageManager().getLaunchIntentForPackage(context.getPackageName());
        if (launchIntent == null) return;
        Notification.Builder notice;
        if (Build.VERSION.SDK_INT >= 26) {
            notifications.createNotificationChannel(
                new NotificationChannel(CHANNEL, "AFK reminders", NotificationManager.IMPORTANCE_DEFAULT));
            notice = new Notification.Builder(context, CHANNEL);
        } else {
            notice = new Notification.Builder(context);
        }
        notifications.notify(NOTICE_ID, notice
            .setSmallIcon(android.R.drawable.ic_lock_idle_alarm)
            .setContentTitle("AFK paused")
            .setContentText("Your street has stopped earning. Open the game to resume trading.")
            .setContentIntent(PendingIntent.getActivity(context, NOTICE_ID, launchIntent, FLAGS))
            .setAutoCancel(true)
            .build());
    }

    public static final class Receiver extends BroadcastReceiver {
        @Override
        public void onReceive(Context context, Intent intent) {
            deliver(context, intent.getLongExtra(DEADLINE, -1));
        }
    }
}
