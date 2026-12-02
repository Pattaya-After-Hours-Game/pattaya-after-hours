extends RefCounted
const Campaign = preload("res://scripts/campaign.gd")
const Lifecycle = preload("res://scripts/web_lifecycle.gd")
const AfkFixture = preload("res://tests/afk_offline_check.gd")

func return_to_tab(life: Node, test: SceneTree) -> void:
	life.set_hidden(false)
	life._process(10.0)
	await test.process_frame

func run(test: SceneTree) -> void:
	var app = load("res://main.tscn").instantiate()
	test.root.add_child(app)
	app.set_process(false)
	var life = Lifecycle.new()
	app.add_child(life)
	life.set_process(false)
	var before := JSON.stringify(app.model.s)
	var saved := FileAccess.get_file_as_string(Campaign.SAVE)
	life.set_hidden(true)
	life.set_hidden(true)
	app._process(60)
	await return_to_tab(life,test)
	test.check(JSON.stringify(app.model.s)==before and FileAccess.get_file_as_string(Campaign.SAVE)==saved,"Browser menu visibility never claims, advances or saves before Resume")
	app.boot_menu = false
	app.model = AfkFixture.new().prepared()
	app.render()
	life.set_hidden(true)
	test.check(test.paused and app.application_suspended,"Hidden browser pauses the complete game tree")
	app.model.s.street.last_seen -= 90
	var absence: int = app.model.s.street.last_seen
	life.set_hidden(true)
	test.check(app.model.s.street.last_seen==absence,"Duplicate browser hide does not overwrite the absence checkpoint")
	await return_to_tab(life,test)
	test.check(not test.paused and app.model.street.catching_up(),"Returning to normal play queues the existing AFK catch-up")
	while app.model.street.catching_up(): app._process(.016)
	before = JSON.stringify(app.model.s)
	await return_to_tab(life,test)
	test.check(JSON.stringify(app.model.s)==before,"Duplicate browser return cannot pay or simulate time twice")
	# An explicit incident decision is frozen, even with AFK enabled.
	app.news_issue = {"test_decision":true}
	life.set_hidden(true)
	app.model.s.street.last_seen -= 90
	var day: int = app.model.s.day
	var cash: float = app.model.s.cash
	await return_to_tab(life,test)
	test.check(not app.model.street.catching_up() and app.model.s.day==day and app.model.s.cash==cash,"Browser return does not catch up an explicit pending decision")
	app.news_issue = {}
	# Hide arriving before the deferred resume must keep the tree suspended.
	life.set_hidden(true)
	life.set_hidden(false)
	life._process(1)
	life.set_hidden(true)
	await test.process_frame
	test.check(test.paused and app.application_suspended,"Rapid hide/show/hide cannot wake a hidden game")
	await return_to_tab(life,test)
	test.paused = true
	life.set_hidden(true)
	await return_to_tab(life,test)
	test.check(test.paused,"Browser lifecycle preserves an existing explicit pause")
	test.paused = false
	app.queue_free()
	await test.process_frame
