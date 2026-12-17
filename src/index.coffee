require = process.mainModule.require
fs = require 'fs'
path = require 'path'

hotkeys = require 'hotkeys.coffee'
commandCards = hotkeys.commandCards
raceCards = hotkeys.raceCards
groupMeta = hotkeys.groupMeta

keyboards = require 'keyboards.coffee'
keyCodeMaps = keyboards.keyCodeMaps
keyboardLabels = keyboards.keyboardLabels
keyboardMeta = keyboards.keyboardMeta
keyboards = keyboards.keyboards

customHotkeysDir = path.resolve process.cwd(), 'custom_hotkeys'
rawHotkeyFiles = {}
rawHotkeyLabels = {}

walkHotkeysDir = (dir, relDir = '') ->
	return unless fs.existsSync dir
	for entry in fs.readdirSync dir
		fullPath = path.join dir, entry
		stat = fs.statSync fullPath
		if stat.isDirectory()
			nextRel = if relDir then "#{relDir}/#{entry}" else entry
			walkHotkeysDir fullPath, nextRel
		else if /\.SC2Hotkeys$/i.test entry
			relPath = if relDir then "#{relDir}/#{entry}" else entry
			baseName = entry.replace(/\.SC2Hotkeys$/i, '').trim()
			label = if relDir then "#{relDir}/#{baseName}" else baseName
			rawHotkeyFiles[relPath] = fs.readFileSync fullPath, 'utf8'
			rawHotkeyLabels[relPath] = label

walkHotkeysDir customHotkeysDir

sortedHotkeyKeys = Object.keys(rawHotkeyFiles).sort (a, b) ->
	return -1 if a is 'TheCore_5.0_Right_Plus.SC2Hotkeys'
	return 1 if b is 'TheCore_5.0_Right_Plus.SC2Hotkeys'
	aSub = a.indexOf('/') isnt -1
	bSub = b.indexOf('/') isnt -1
	return -1 if not aSub and bSub
	return 1 if aSub and not bSub
	a.localeCompare b

defaultHotkeyFiles = {}
defaultHotkeyLabels = {}
embeddedHotkeyBytes = 0
embeddedHotkeyBudget = 2 * 1024 * 1024
for k in sortedHotkeyKeys
	defaultHotkeyLabels[k] = rawHotkeyLabels[k]
	fileTxt = rawHotkeyFiles[k]
	if fileTxt? and (embeddedHotkeyBytes is 0 or embeddedHotkeyBytes + fileTxt.length <= embeddedHotkeyBudget)
		defaultHotkeyFiles[k] = fileTxt
		embeddedHotkeyBytes += fileTxt.length

defaultHotkeysText = defaultHotkeyFiles[sortedHotkeyKeys[0]] or ''

fnJSON = (o) -> JSON.stringify o, (k,v) ->
	if typeof v is 'function' then v.toString() else v

loadHotkeys =(keyText)->
	map = {}
	for line in keyText.split /\r?\n/
		continue unless m = line.match /^([\w\/]+)=([\w\+,]+)$/
		map[m[1]] = m[2].split(',')
	map

commandDisplayMap =
	HellionTank: 'Hellbat'
commandDisplayName =(command)->
	if m = command.match /(ControlGroup|Camera)\w+(\d)/
		m[2]
	else
		commandDisplayMap[command] or command.replace /([a-z])([A-Z])/g, "$1 $2"

commandClassMap = {}
commandClass =(command)->
	if m = command.match /((ControlGroup|Camera)\w+)\d/
		m[1]
	else if command.match /^CommanderAbility\d/
		'CommanderAbility'
	else
		commandClassMap[command] or command

String.prototype.repeat = (n)-> if n then new Array( n + 1 ).join(this) else ''
String.prototype.trim = -> @replace /(^\s+|\s+$)/g, ''

touch =->text '&nbsp;'

classKeyMap =
	Apostrophe: '\''
	SemiColon: ';'
	Slash: '/'
	Comma: ','
	Grave: '`'
	BracketClose: ']'
	BracketOpen: '['
	CapsLock: 'CAPS'
	Control: 'CTRL'
	Shift: 'SHIFT'
	Alt: 'ALT'
	Enter:'ENTER'
	Backspace: 'BACKSPACE'
	Windows: 'WIN'
	Menu: 'MENU'
	Space: 'SPACE'
	Period: '.'
	Minus: '-'
	Equals: '='
	Backslash: '\\'
	Tab: 'TAB'
	Escape: 'ESC'

keyClassMap = {}
keyClassMap[v] = k for k, v of classKeyMap
keyClass = (key)-> if voidKey key then 'void' else keyClassMap[(key or '').split(' ')[0]] or (key or '').trim()

indented = (fn)->(args..., o={})->
	out = fn(args..., o)
	out = out.join('\n') if typeof out is 'object'
	out = out.replace /\n/g, "\n#{'\t'.repeat o.indent}"
	out

sizeClass = (size)-> size.toString().replace /\./, '-'
keySizes = [0.5, 1, 1.5, 1.75, 2, 2.25, 2.5, 2.75, 6]
keySizeStyles = indented -> "key-size-width '#{sizeClass size}', #{size}" for size in keySizes

raceClass = (raceName)-> raceName
eachRace = indented (fn)-> fn(race) for race of raceCards

doctype 5
html ->
	head ->
		meta charset: 'utf-8'
		title 'TheCore SC2 Hotkey Visualizer'
		styles = """

border-radius()
	-webkit-border-radius arguments
	-moz-border-radius arguments
	border-radius arguments
selectable(yes)
	unless yes
		-webkit-touch-callout none;
		-webkit-user-select none;
		-khtml-user-select none;
		-moz-user-select none;
		-ms-user-select none;
		user-select none;
transition()
	transition arguments
	-webkit-transition arguments
	-moz-transition arguments
	-o-transition arguments
	-ms-transition arguments

animation()
	animation arguments
	-webkit-animation arguments
	-moz-animation arguments
	-o-animation arguments
	-ms-animation arguments

transform()
	transform arguments
	-webkit-transform arguments
	-moz-transform arguments
	-o-transform arguments
	-ms-transform arguments

box-shadow()
	box-shadow arguments
	-webkit-box-shadow arguments
	-moz-box-shadow arguments
	-o-box-shadow arguments
	-ms-box-shadow arguments
text-shadow()
	text-shadow arguments
	-webkit-text-shadow arguments
	-moz-text-shadow arguments
	-o-text-shadow arguments
	-ms-text-shadow arguments

uiColor = #18c6c6
uiGlowColor = #16b6b6

fade(color, alpha)
	rgba(red(color),green(color),blue(color),alpha)

body
	font-family 'Helvetica', sans-serif
	background-color black
	margin 0
	padding 12px 20px 60px 20px
	color white
	text-shadow white 0 0 5px
	background-image url('gray-background.png')
	background-position 202px 0px
	.left-strip
		background-image url('teal-left.png')
		width 202px
		height 100%
		position fixed
		left 0
		top 0
		z-index -10
.grid
	width 100%
	height 100%
	position fixed
	top 0
	left 0
	z-index -1
	background-size 80px
	opacity 0.1
	pointer-events none
.title
	color white
	text-shadow white
	font-family Helvetica
	position fixed
	z-index -5
	right 10px
	bottom 10px
	opacity 0.55
	font-size 45px
	font-weight lighter
	background-image url('the-core-alpha.png')
	height 65px
	width 300px
	padding-top 300px
	text-align center
	background-repeat no-repeat
	background-size 300px
	pointer-events none
	.the
		color #ADADAD
		text-shadow #ADADAD 0 0 10px
	.braces
		color uiColor
		text-shadow uiGlowColor 0 0 10px
.container
	width 1140px
	max-width 98vw
	padding 10px
	margin auto

.keyboard
	height 395px
	overflow visible
	position relative
	&.keyboard-hhkb
		height 310px
		.mouse
			top 21px
	.inner
		width 900px
		position relative
		left 0

key-color = uiColor
key-width = 60px
key-height = key-width
key-border-width = 2px
key-margin = 2px
key-inner-height = key-height - key-margin * 2 - key-border-width * 2
key-border-radius = 3px

.mouse
	border-radius 50px
	border key-border-width*2 solid fade(key-color, 50%)
	box-shadow fade(key-color, 30%) 0 0 10px, inset fade(key-color, 30%) 0 0 10px
	background-color transparent
	width 150px
	height 200px
	padding 25px
	position absolute
	top 100px
	left 925px
	opacity 1
	.key-ForwardMouseButton,.key-BackMouseButton
		position absolute
		left -20px
		&.key-size-0-5
			.map
				width key-width
				overflow visible
				left 0 - key-width * 0.5
	.key-ForwardMouseButton
		top 60px
	.key-BackMouseButton
		top 140px

.row
	height key-height
	float left
	width 100%
	&.row-0-5
		height key-width * 0.5

@keyframes pulse-background
	0%
		background-color fade(lighten(key-color, 10%), 5%)
	100%
		background-color fade(darken(key-color, 10%), 30%)

.key
	float left
	position relative

	&.key-void
		background-color transparent !important
		box-shadow none !important
		border-color transparent !important

	border-radius key-border-radius
	margin key-margin

	cursor pointer
	selectable false

	border key-border-width solid fade(key-color, 50%)
	box-shadow fade(key-color, 30%) 0 0 5px, inset fade(key-color, 30%) 0 0 5px
	background-color transparent

	.overlay
		position absolute
		top -4px
		left -4px
		opacity 0
		z-index 200
		height key-inner-height
		border-radius key-border-radius
		transition opacity 0.3s, top 0.3s, left 0.3s
		&.black
			background-color fade(white, 50%)
			box-shadow fade(white, 30%) 0 0 15px, inset fade(white, 30%) 0 0 15px
		&.white
			background-color fade(uiColor, 50%)
			box-shadow fade(uiColor, 50%) 0 0 15px, inset fade(uiColor, 50%) 0 0 15px
	&:hover
		.overlay.white
			opacity 1
	&.selected
		.overlay.black
			top 0
			left 0
			opacity 1
		.overlay.white
			top 0
			left 0
			opacity 0
		.cap,.maps
			top 0
			left 0
	&.key-Control, &.key-Shift, &.key-Alt, &.key-FN
		animation pulse-background 3s alternate linear infinite
		&:hover, &:active, &.selected
			animation none

	height key-inner-height
	key-size-width(size, mult)
		&.key-size-{size}
			key-inner-width = (key-width * mult) - key-margin * 2 - key-border-width * 2
			width key-inner-width
			.map
				width key-inner-width
			.overlay
				width key-inner-width
	#{keySizeStyles indent: 1}

	.cap
		margin-top 15px
		text-align center
		text-shadow black 0 0 1px
		font-weight bold
		font-size 12px
	.maps
		position absolute
		top -4px
		left -4px
		transition top 0.3s, left 0.3s
	map()
		overflow hidden
		max-height key-height - key-margin * 2
		margin-top 2px
		font-size 11px
	.map
		map()
		position absolute
		top 0
		left 0
		&.map-command
			z-index 1
			background-color fade(white, 60%)
			box-shadow uiColor 0 0 15px, inset uiColor 0 0 7px
			text-shadow black 0 0 1px
		&.map-global
			z-index 10
			background-color fade(uiColor, 30%)
			box-shadow uiColor 0 0 7px, inset uiColor 0 0 7px
			color white
			text-shadow white 0 0 1px
		&.map-has-icon
			background-color #070b0f
			background-size contain
			background-repeat no-repeat
			background-position center
			border-radius key-border-radius
			height key-inner-height
			margin-top 0
			text-indent -9999px
			z-index 100
		&.is-active-candidate
			z-index 120

		&.command-ControlGroupRecall,&.command-ControlGroupAppend,&.command-ControlGroupAssign,&.command-ControlGroupAppendAndSteal,&.command-ControlGroupAssignAndSteal,&.command-CameraSave,&.command-CameraView,&.command-CommanderAbility
			height key-inner-height
			margin-top 0
			box-sizing border-box
			padding 2px 1px
			display flex
			flex-direction column
			align-items center
			justify-content space-between
			text-align center
			font-size 17px
			line-height 18px
			font-weight bold
			color #fff
			z-index 90
			&:before, &:after
				font-size 9px
				line-height 11px
				display block
				width 100%
				margin-top 0
				font-weight bold
				letter-spacing 0.3px
				border-radius 3px
		&.command-ControlGroupRecall,&.command-ControlGroupAppend,&.command-ControlGroupAssign,&.command-ControlGroupAppendAndSteal,&.command-ControlGroupAssignAndSteal
			background-color #0b2419
			box-shadow lightgreen 0 0 7px, inset lightgreen 0 0 7px
			&:before
				content 'Group'
				color #a8ffbf
		&.command-CameraSave,&.command-CameraView
			background-color #0b1f30
			box-shadow lightblue 0 0 7px, inset lightblue 0 0 7px
			&:before
				content 'Cam'
				color #9ee6ff
		&.command-ControlGroupRecall
			&:after
				content 'SEL'
				color #d7ffe1
				background-color fade(lightgreen, 22%)
		&.command-CameraView
			&:after
				content 'JUMP'
				color #d7f5ff
				background-color fade(lightblue, 22%)
		&.command-CameraSave
			&:after
				content 'SET'
				background-color fade(lightgreen, 30%)
				box-shadow lightgreen 0 0 7px, inset lightgreen 0 0 7px
		&.command-ControlGroupAppend
			&:after
				content 'ADD'
				background-color fade(lightblue, 30%)
				box-shadow lightblue 0 0 7px, inset lightblue 0 0 7px
		&.command-ControlGroupAssign
			&:after
				content 'SET'
				background-color fade(pink, 30%)
				box-shadow pink 0 0 7px, inset pink 0 0 7px
		&.command-ControlGroupAppendAndSteal
			&:after
				content 'ADD+'
				background-color fade(#00e5ff, 35%)
				box-shadow #00e5ff 0 0 7px, inset #00e5ff 0 0 7px
		&.command-ControlGroupAssignAndSteal
			&:after
				content 'SET+'
				background-color fade(#ffca28, 35%)
				box-shadow #ffca28 0 0 7px, inset #ffca28 0 0 7px
		&.command-TownCamera
			height key-inner-height
			margin-top 0
			box-sizing border-box
			padding 2px
			display flex
			align-items center
			justify-content center
			text-align center
			font-size 11px
			line-height 13px
			font-weight bold
			color #dff7ff
			background-color #0b1f30
			box-shadow lightblue 0 0 7px, inset lightblue 0 0 7px
			z-index 90
		&.command-CommanderAbility
			font-size 11px
			line-height 14px
			padding-top 12px
			background-color fade(#ffca28, 25%)
			box-shadow #ffca28 0 0 7px, inset #ffca28 0 0 7px

	&.has-candidates::after
		content attr(data-cand-count)
		position absolute
		top -5px
		right -5px
		z-index 130
		min-width 15px
		height 15px
		line-height 15px
		padding 0 3px
		border-radius 8px
		background-color #062a33
		border 1px solid uiColor
		color #b8ffff
		font-size 10px
		font-weight bold
		text-align center
		box-shadow 0 0 6px rgba(0, 229, 255, 0.55)
		pointer-events none

.skill-candidates
	display none
	align-items center
	flex-wrap wrap
	gap 8px
	margin 6px 0 8px 0
	padding 7px 12px
	border-radius 8px
	background-color #08181b
	border 2px solid fade(uiColor, 50%)
	box-shadow fade(uiColor, 35%) 0 0 10px
	font-size 12px
	&.visible
		display flex
	.cand-title
		color #9cf5f5
		font-weight bold
		margin-right 4px
	.cand-item
		display inline-flex
		align-items center
		gap 6px
		padding 3px 9px 3px 4px
		border-radius 6px
		border 1px solid fade(uiColor, 40%)
		background-color #0d2227
		color #e8ffff
		cursor pointer
		transition border-color 0.15s, box-shadow 0.15s, background-color 0.15s
		&:hover
			border-color uiColor
			background-color #133139
			box-shadow fade(uiColor, 45%) 0 0 8px
		&.selected
			border-color #00ffff
			background-color #143f4a
			box-shadow #00ffff 0 0 8px
		.cand-icon
			width 26px
			height 26px
			border-radius 4px
			background-color #070b0f
			background-size contain
			background-repeat no-repeat
			background-position center
			flex 0 0 26px
		.cand-label
			font-weight 600
	.cand-close
		margin-left auto
		padding 2px 7px
		border-radius 4px
		border 1px solid fade(uiColor, 35%)
		background-color transparent
		color #9cf5f5
		cursor pointer
		&:hover
			border-color uiColor
			color #fff

.status-strip
	display flex
	flex-direction column
	align-items stretch
	gap 6px
	margin 6px 0 10px 0
	padding 6px 12px
	border-radius 8px
	background-color fade(uiColor, 10%)
	border 2px solid fade(uiColor, 30%)
	box-shadow fade(uiColor, 30%) 0 0 8px
	font-size 13px
	.status-left
		width 100%
		min-height 18px
		line-height 18px
		white-space nowrap
		overflow hidden
		text-overflow ellipsis
		color #d7ffff
	.status-mods
		width 100%
		display flex
		align-items center
		flex-wrap wrap
		gap 8px
		.layout-label
			margin-left 6px
			color #9cf5f5
		.keyboard-layout, .hotkey-file
			padding 3px 8px
			border-radius 5px
			border 1px solid fade(uiColor, 55%)
			background-color #08181b
			color #fff
			font-size 12px
			outline none
			cursor pointer
			box-shadow fade(uiColor, 25%) 0 0 6px
			&:hover, &:focus
				border-color uiColor
				box-shadow uiColor 0 0 8px
		.mod-pill
			padding 2px 8px
			border-radius 4px
			border 1px solid fade(uiColor, 45%)
			background-color fade(uiColor, 15%)
			cursor pointer
			font-size 12px
			&.active
				background-color fade(uiColor, 45%)
				box-shadow uiColor 0 0 8px

.unit-icon
	icon-width = 50px
	icon-height = 50px
	flex 0 0 icon-width
	border-radius 3px
	width icon-width
	height icon-height
	background-color #070b0f
	background-size cover
	background-position center
	background-repeat no-repeat

	text-indent -9999px

	cursor pointer
	position relative
	transform-origin center center
	transition transform 0.16s ease, box-shadow 0.16s ease

	&.selected
		transform scale(1.16)
		z-index 15
		outline 2px solid #ffffff
	&:hover
		transform scale(1.24)
		z-index 25

Zerg-color = #8218c6
Protoss-color = #e6e240
Terran-color = #c61818

.races-commands
	display block
	position relative
	padding-bottom 40px

.race-commands
	width 1130px
	max-width 100%
	&.hide
		display none
	.unit-commands
		width 100%
		box-sizing border-box
		margin-top 10px
		padding 8px 10px 10px 10px
		border-radius 15px
		&.hidden-by-mode
			display none
		.unit-list
			display flex
			flex-wrap wrap
			gap 6px
			align-items center
		h3
			margin 0 0 8px 0
			font-size 15px
			display flex
			align-items center
			gap 8px
			.group-portrait
				width 22px
				height 22px
				border-radius 4px
				object-fit cover

	race-unit-icon-color(race, color)
		&.race-{race}
			.unit-icon
				box-shadow color 0 0 7px, inset color 0 0 7px
	#{eachRace ((race)-> "race-unit-icon-color '#{race}', #{race}-color"), indent: 1}

	race-background-color(race, color)
		&.race-{race} .unit-commands
			background-color #080d12
			background-image linear-gradient(fade(color, 16%), fade(color, 16%))
			border 4px solid fade(color, 30%)
			box-shadow fade(color, 50%) 0px 0px 10px
		&.race-{race}
			h3
				color fade(color, 85%)
				text-shadow fade(color, 40%) 0px 0px 5px

	#{eachRace ((race)-> "race-background-color '#{race}', #{race}-color"), indent: 1}

.races-icons
	margin-top 4px
	margin-bottom 8px
	min-height 75px
	display flex
	align-items center
	justify-content space-between
	flex-wrap wrap
	gap 12px
	.race-group
		display flex
		align-items center
		gap 8px
	h3
		color fade(white, 75%)
		text-shadow fade(white, 50%) 0 0 2px
		font-weight normal
		margin 0 12px
		font-size 16px
	.mode-tabs
		display flex
		gap 8px
		align-items center
		.mode-tab
			padding 7px 14px
			border-radius 8px
			border 2px solid fade(uiColor, 40%)
			background-color fade(uiColor, 10%)
			color #fff
			cursor pointer
			font-size 13px
			font-weight bold
			transition background-color 0.25s, box-shadow 0.25s
			&:hover
				background-color fade(uiColor, 25%)
				box-shadow fade(uiColor, 50%) 0 0 10px
			&.selected
				background-color fade(uiColor, 35%)
				border-color uiColor
				box-shadow uiColor 0 0 12px, inset uiColor 0 0 8px
	.race-icon
		transition background-color 0.4s, border-color 0.4s
		width 70px
		height 70px
		border-width 4px
		border-style solid
		border-color transparent
		border-radius 7px
		cursor pointer
		text-indent -9999px
		race-color(race, color)
			&.race-{race}
				&:hover, &.selected
					border 4px solid fade(color, 45%)
					box-shadow fade(color, 55%) 0px 0px 10px, inset fade(color, 50%) 0px 0px 10px
				&.selected
					background-color fade(color, 18%)
		#{eachRace ((race)-> "race-color '#{race}', #{race}-color"), indent: 2}

		background-repeat no-repeat
		background-size contain
		background-color transparent
		race-background(race)
			&.race-{race}
				background-image url('icons/'+race+'.png')
		#{eachRace ((race)-> "race-background '#{race}'"), indent: 2}

.messages
	position fixed
	top 16px
	right 20px
	text-align right
	color white
	text-shadow fade(white,30%) 0 0 10px
	z-index 400
	width 360px
	pointer-events none
	h3
		transition top 2.5s, opacity 1.5s
		margin 0 0 4px 0
		padding 0
		font-size 16px
		&.hide
			opacity 0

			"""

		stylus styles

		script src: 'lib/zepto.min.js'
		script src: 'lib/zepto.cookie.min.js'
		script src: 'lib/coffeecup.js'

	blankRow = (row)-> if Array.isArray(row) then row.length is 0 else Object.keys(row).length is 0

	voidKey = (key)-> key and key.match /_\d+/
	formatKeyCap =(key)->
		return '&nbsp;' if voidKey key
		key.split(' ')[0]

	renderKeyboard = (keyboard)->
		keyboard or= @keyboard
		text
		div '.mouse', ->
			button =(which, size)->
				div ".#{which.toLowerCase()}-button.key.key-size-#{sizeClass size}.key-#{which}MouseButton", ->
						div '.overlay.black', touch
						div '.overlay.white', ->
							div '.cap', -> which
						div '.maps', ->
			button which, size for which, size of {Left:1, Middle:0.5,Right:1,Forward:0.5,Back:0.5}
		for row in keyboard
			div ".row.#{'row-0-5' if blankRow row}", ->
				if Array.isArray row
					for item in row
						if Array.isArray item
							key = item[0]
							size = item[1] or 1
						else if typeof item is 'object' and item isnt null
							key = item.key
							size = item.size or 1
						else
							key = item
							size = 1
						div ".key.key-#{keyClass key}.key-size-#{sizeClass size}", ->
							div '.overlay.black', touch
							div '.overlay.white', ->
								div '.cap', -> formatKeyCap key
							div '.maps', ->
				else
					for key, size of row
						size = 1 if typeof size is 'string'
						div ".key.key-#{keyClass key}.key-size-#{sizeClass size}", ->
							div '.overlay.black', touch
							div '.overlay.white', ->
								div '.cap', -> formatKeyCap key
							div '.maps', ->

	containerTemplate = ->
		div '.keyboard', ->
			div '.inner', ->
		div '.skill-candidates', ->
		div '.status-strip', ->
			div '.status-left', -> 'Select a unit or building below (click Shift / Ctrl / Alt keys or hold them on your keyboard to view modifier layers)'
			div '.status-mods', ->
				span '.mod-label', -> 'Layer:'
				span '.mod-pill.mod-base.active', 'data-mod': 'base', -> 'Base'
				span '.mod-pill', 'data-mod': 'Shift', -> 'Shift'
				span '.mod-pill', 'data-mod': 'Control', -> 'Ctrl'
				span '.mod-pill', 'data-mod': 'Alt', -> 'Alt'
				span '.mod-pill.mod-fn', 'data-mod': 'FN', -> 'Fn'
				span '.layout-label', -> 'Layout:'
				select '.keyboard-layout', ->
					for kb of window.keyboards
						label = window.keyboardLabels?[kb] or kb
						option value: kb, selected: (kb is TheCore.currentKeyboard), -> label
				span '.layout-label', -> 'Hotkeys:'
				select '.hotkey-file', ->
					for hk of window.hotkeyLabels
						label = window.hotkeyLabels?[hk] or hk
						option value: hk, selected: (hk is TheCore.currentHotkeyFile), -> label

		div '.races-icons', ->
			div '.race-group', ->
				for race of TheCore.raceCards
					div ".race-icon.race-#{raceClass race}", title: race, -> race
				h3 '.selected-unit-label', -> 'Select a unit or building'
			div '.mode-tabs', ->
				for m in [{id:'all', label:'All'}, {id:'versus', label:'Versus'}, {id:'campaign', label:'Campaign'}, {id:'coop', label:'Co-op'}]
					div ".mode-tab#{if m.id is 'all' then '.selected' else ''}", 'data-mode': m.id, -> m.label

		div '.races-commands', ->
			for race, kinds of TheCore.raceCards
				div ".race-commands.race-#{raceClass race}", ->
					for kind, units of kinds
						meta = TheCore.groupMeta[kind] or {mode: 'versus', label: kind}
						div ".unit-commands.kind-#{kind}", 'data-mode': meta.mode, ->
							h3 ->
								if meta.portrait
									img '.group-portrait', src: "icons/#{meta.portrait}", alt: meta.label
								span -> "#{race} — #{meta.label}"
							div '.unit-list', ->
								for unitName, unit of units
									div ".unit-icon.unit-#{unitName}", title: (unit.displayText or unitName), style: "background-image: url('icons/#{unit.icon}')", -> unit.displayText or unitName

	body ->
		div '.grid', ->
		div '.left-strip', ->
		div '.title', ->
			span '.braces', -> '{&nbsp;&nbsp;'
			span '.the', -> 'The'
			span '.core', -> 'Core'
			span '.braces', -> '&nbsp;&nbsp;}'
		div '.messages', ->
		div '.container', ->

		coffeescript ->
			window.TheCore = {}
		script "window.containerTemplate = #{containerTemplate.toString()};"
		script "window.keyboards = #{JSON.stringify(keyboards)};"
		script "window.keyboardLabels = #{JSON.stringify(keyboardLabels)};"
		script "window.keyboardMeta = #{JSON.stringify(keyboardMeta)};"
		script "window.keyCodeMaps = #{JSON.stringify(keyCodeMaps)};"
		script "window.keyboardTemplate = #{renderKeyboard.toString()};"
		script "window.touch = #{touch.toString()};"
		script "window.blankRow = #{blankRow.toString()};"
		script "window.formatKeyCap = #{formatKeyCap.toString()};"
		script "window.sizeClass = #{sizeClass.toString()};"
		script "window.raceClass = #{raceClass.toString()};"
		script "window.keyClassMap = #{JSON.stringify(keyClassMap)};"
		script "window.voidKey = #{voidKey.toString()};"
		script "window.keyClass = #{keyClass.toString()};"
		script "window.commandDisplayMap = #{JSON.stringify(commandDisplayMap)};"
		script "window.commandDisplayName = #{commandDisplayName.toString()};"
		script "window.commandClassMap = #{JSON.stringify(commandClassMap)};"
		script "window.commandClass = #{commandClass.toString()};"
		script "window.loadHotkeys = #{loadHotkeys.toString()};"
		script "window.hotkeyFiles = #{JSON.stringify(defaultHotkeyFiles)};"
		script "window.hotkeyLabels = #{JSON.stringify(defaultHotkeyLabels)};"
		script "window.defaultHotkeysText = #{JSON.stringify(defaultHotkeysText)};"
		script "TheCore.raceCards = #{fnJSON(raceCards)};"
		script "TheCore.commandCards = #{fnJSON(commandCards)};"
		script "TheCore.groupMeta = #{JSON.stringify(groupMeta)};"

		coffeescript -> String.prototype.trim = -> @replace /(^\s+|\s+$)/g, ''

		coffeescript ->
			# Discard any previously saved keymap cookies
			for oldCookie in ['hotkey-file-val', 'display-side-val', 'keyboard-layout-val', 'tutorial-dismiss', 'race-selected', 'unit-selected']
				$.fn.cookie(oldCookie, null)

			embeddedHotkeyFiles = $.extend({}, window.hotkeyFiles or {})
			liveHotkeysDiscovered = no

			window.fetchHotkeyFile = (hkId, cb)->
				if window.hotkeyFiles[hkId]?
					cb window.hotkeyFiles[hkId], yes
					return
				if window.location.protocol is 'file:'
					if embeddedHotkeyFiles[hkId]?
						window.hotkeyFiles[hkId] = embeddedHotkeyFiles[hkId]
						cb embeddedHotkeyFiles[hkId], yes
					else
						cb window.defaultHotkeysText, no
					return
				encodedUrl = "../custom_hotkeys/#{hkId.split('/').map(encodeURIComponent).join('/')}"
				$.ajax
					url: encodedUrl
					dataType: 'text'
					cache: false
					success: (txt)->
						if typeof txt is 'string' and txt.length > 0
							window.hotkeyFiles[hkId] = txt
							cb txt, yes
						else if embeddedHotkeyFiles[hkId]?
							cb embeddedHotkeyFiles[hkId], yes
						else
							cb window.defaultHotkeysText, no
					error: ->
						if embeddedHotkeyFiles[hkId]?
							window.hotkeyFiles[hkId] = embeddedHotkeyFiles[hkId]
							cb embeddedHotkeyFiles[hkId], yes
						else
							cb window.defaultHotkeysText, no

			startApp = ->
				savedHotkey = $.fn.cookie('sc2-hotkey-file')
				firstHotkey = (k for k of window.hotkeyLabels)[0]
				chosenHotkey = if savedHotkey and window.hotkeyLabels[savedHotkey]? then savedHotkey else firstHotkey
				TheCore.currentHotkeyFile = chosenHotkey

				savedLayout = $.fn.cookie('sc2-keyboard-layout')
				firstLayout = (k for k of window.keyboards)[0]
				TheCore.currentKeyboard = if savedLayout and window.keyboards[savedLayout] then savedLayout else firstLayout

				fetchHotkeyFile chosenHotkey, (txt)->
					TheCore.currentHotkeysText = txt
					do renderContainer

			loadCustomHotkeys = (cb)->
				discovered = []
				pendingDirs = 0
				scanDir = (relDir)->
					pendingDirs += 1
					url = if relDir then "../custom_hotkeys/#{relDir.split('/').map(encodeURIComponent).join('/')}/" else '../custom_hotkeys/'
					$.ajax
						url: url
						dataType: 'text'
						cache: false
						success: (listingHtml)->
							re = /href=["']([^"'?#]+)["']/gi
							curPrefix = if relDir then "/custom_hotkeys/#{relDir}/" else '/custom_hotkeys/'
							while m = re.exec(listingHtml)
								rawHref = m[1]
								continue if rawHref is '../' or rawHref is './' or /^[a-z]+:/i.test(rawHref)
								if rawHref.indexOf('/') is 0
									decodedHref = decodeURIComponent rawHref
									continue unless decodedHref.indexOf(curPrefix) is 0 and decodedHref.length > curPrefix.length
									rawHref = rawHref.slice(rawHref.replace(/\/$/, '').lastIndexOf('/') + 1) + (if /\/$/.test(rawHref) then '/' else '')
									rawHref = rawHref.replace(/\/\/$/, '/')
								if /\/$/.test rawHref
									subName = decodeURIComponent rawHref.replace(/\/$/, '').split('/').pop()
									continue if not subName or subName is '.' or subName is '..'
									nextRel = if relDir then "#{relDir}/#{subName}" else subName
									scanDir nextRel
								else if /\.SC2Hotkeys$/i.test rawHref
									fileName = decodeURIComponent rawHref.split('/').pop()
									relPath = if relDir then "#{relDir}/#{fileName}" else fileName
									discovered.push { relPath, relDir, fileName } unless relPath in (d.relPath for d in discovered)
							pendingDirs -= 1
							finishScan() if pendingDirs is 0
						error: ->
							pendingDirs -= 1
							finishScan() if pendingDirs is 0

				finishScan = ->
					unless discovered.length
						cb()
						return
					discovered.sort (a, b)->
						return -1 if a.relPath is 'TheCore_5.0_Right_Plus.SC2Hotkeys'
						return 1 if b.relPath is 'TheCore_5.0_Right_Plus.SC2Hotkeys'
						aSub = Boolean a.relDir
						bSub = Boolean b.relDir
						return -1 if not aSub and bSub
						return 1 if aSub and not bSub
						a.relPath.localeCompare b.relPath
					window.hotkeyLabels = {}
					window.hotkeyFiles = {}
					liveHotkeysDiscovered = yes
					for d in discovered
						baseName = d.fileName.replace(/\.SC2Hotkeys$/i, '').trim()
						label = if d.relDir then "#{d.relDir}/#{baseName}" else baseName
						window.hotkeyLabels[d.relPath] = label
					cb()

				scanDir ''

			loadCustomLayouts = (cb)->
				discovered = []
				pendingDirs = 0
				scanDir = (relDir)->
					pendingDirs += 1
					url = if relDir then "../custom_layouts/#{relDir.split('/').map(encodeURIComponent).join('/')}/" else '../custom_layouts/'
					$.ajax
						url: url
						dataType: 'text'
						cache: false
						success: (listingHtml)->
							re = /href=["']([^"'?#]+)["']/gi
							curPrefix = if relDir then "/custom_hotkeys/#{relDir}/" else '/custom_hotkeys/'
							while m = re.exec(listingHtml)
								rawHref = m[1]
								continue if rawHref is '../' or rawHref is './' or /^[a-z]+:/i.test(rawHref)
								if rawHref.indexOf('/') is 0
									decodedHref = decodeURIComponent rawHref
									continue unless decodedHref.indexOf(curPrefix) is 0 and decodedHref.length > curPrefix.length
									rawHref = rawHref.slice(rawHref.replace(/\/$/, '').lastIndexOf('/') + 1) + (if /\/$/.test(rawHref) then '/' else '')
									rawHref = rawHref.replace(/\/\/$/, '/')
								if /\/$/.test rawHref
									subName = decodeURIComponent rawHref.replace(/\/$/, '').split('/').pop()
									continue if not subName or subName is '.' or subName is '..'
									nextRel = if relDir then "#{relDir}/#{subName}" else subName
									scanDir nextRel
								else if /\.json$/i.test rawHref
									fileName = decodeURIComponent rawHref.split('/').pop()
									continue if fileName is 'index.json'
									relPath = if relDir then "#{relDir}/#{fileName}" else fileName
									discovered.push { relPath, relDir, fileName } unless relPath in (d.relPath for d in discovered)
							pendingDirs -= 1
							fetchAll() if pendingDirs is 0
						error: ->
							pendingDirs -= 1
							fetchAll() if pendingDirs is 0

				fetchAll = ->
					unless discovered.length
						cb()
						return
					discovered.sort (a, b)->
						return -1 if a.relPath is 'HHKB_USColemak.json'
						return 1 if b.relPath is 'HHKB_USColemak.json'
						aSub = Boolean a.relDir
						bSub = Boolean b.relDir
						return -1 if not aSub and bSub
						return 1 if aSub and not bSub
						a.relPath.localeCompare b.relPath
					loaded = {}
					remaining = discovered.length
					finishOne = ->
						remaining -= 1
						return if remaining > 0
						ordered = (d for d in discovered when loaded[d.relPath.replace(/\.json$/i, '')]?)
						if ordered.length
							window.keyboards = {}
							window.keyboardLabels = {}
							window.keyboardMeta = {}
							for d in ordered
								id = d.relPath.replace /\.json$/i, ''
								entry = loaded[id]
								window.keyboards[id] = entry.rows
								window.keyboardLabels[id] = entry.name
								window.keyboardMeta[id] = { name: entry.name, hhkb: entry.hhkb }
								window.keyCodeMaps[id] ?= window.keyCodeMaps['default']
						cb()
					for item in discovered
						do (item)->
							id = item.relPath.replace /\.json$/i, ''
							baseName = item.fileName.replace /\.json$/i, ''
							encodedUrl = "../custom_layouts/#{item.relPath.split('/').map(encodeURIComponent).join('/')}"
							$.ajax
								url: encodedUrl
								dataType: 'json'
								cache: false
								success: (data)->
									displayBase = data.name or baseName
									label = if item.relDir then "#{item.relDir}/#{displayBase}" else displayBase
									loaded[id] =
										name: label
										hhkb: if data.hhkb? then Boolean(data.hhkb) else id.indexOf('HHKB') isnt -1
										rows: data.rows or data
									finishOne()
								error: -> finishOne()

				scanDir ''

			$ ->
				if window.location.protocol isnt 'file:'
					hotkeysReady = no
					layoutsReady = no
					maybeStart = ->
						do startApp if hotkeysReady and layoutsReady
					loadCustomHotkeys ->
						hotkeysReady = yes
						do maybeStart
					loadCustomLayouts ->
						layoutsReady = yes
						do maybeStart
				else
					do startApp

		coffeescript ->
			window.renderContainer =->
				currentKeyboard = TheCore.currentKeyboard
				$('.container').html coffeecup.render(containerTemplate)

				heldMods = []
				latchedMods = []
				currentMods = []
				fnActive = no
				currentUnit = null
				currentMode = 'all'
				selectedCandidates = {}
				keyCandidatesMap = {}
				activeCandidateKey = null

				TheCore.currentHotkeys = currentHotkeys = loadHotkeys TheCore.currentHotkeysText

				fKeyToBaseKey =
					F1: '1', F2: '2', F3: '3', F4: '4', F5: '5', F6: '6'
					F7: '7', F8: '8', F9: '9', F10: '0', F11: 'Minus', F12: 'Equals'

				resolveKeyClass = (raw)->
					cls = keyClass raw
					if fnActive and currentKeyboard.indexOf('HHKB') is 0 and fKeyToBaseKey[cls]
						fKeyToBaseKey[cls]
					else
						cls

				globalState =
					currentUnit: null
					controlGroup: (null for i in [0..9])

				sendMessage =(text, kind)->
					if text
						message = $ "<h3 class='#{kind or ''}'>#{text}</h3>"
						$('.messages').append message
						setTimeout (->message.addClass 'hide'), 1200
						setTimeout (->message.remove()), 3000

				class Unit
					constructor:(@race, @kind, @name)->
						@icon = $(".race-#{@race} .kind-#{@kind} .unit-#{@name}")
						@card = TheCore.raceCards[@race][@kind][@name]
						@displayText = @card.displayText or @name
						@commands = {}
						for k, v of @card.commands when k isnt 'inherit'
							@commands[k] = $.extend({}, v)
						if @card.commands.inherit
							for path in @card.commands.inherit
								parts = path.split '.'
								inherited = TheCore.commandCards
								while parts.length
									inherited = inherited[parts.shift()]
								for k, v of inherited
									@commands[k] ?= $.extend({}, v)

						for name, command of @commands
							for key in ['if','on']
								command[key] = eval("(#{command[key]})") if typeof command[key] is 'string'

					@fromIcon: ($icon)->
						race = (($icon.closest '.race-commands')[0].className.match /race-commands race-(\w+)/)[1]
						kind = (($icon.closest '.unit-commands')[0].className.match /unit-commands kind-(\w+)/)[1]
						unit = (($icon.closest '.unit-icon')[0].className.match /unit-icon unit-(\w+)/)[1]
						new Unit race, kind, unit
					globalState: globalState

				recomputeMods =->
					merged = []
					for m in heldMods.concat(latchedMods)
						merged.push m unless m in merged
					currentMods = merged

				recordCandidate = (keyCls, entry)->
					list = (keyCandidatesMap[keyCls] ?= [])
					for existing in list
						return if existing.name is entry.name and existing.kind is entry.kind
					list.push entry

				showMapsForUnit =(unit)->
					for name, command of unit.commands
						continue if name is 'inherit'
						if typeof command.if is 'function'
							if not command.if.call(unit)
								continue
						unless keys = currentHotkeys[command.hotkeyCode or name]
							continue
						for key in keys
							[mods..., key] = key.split '+'
							continue if mods and (no in (mod in mods for mod in currentMods) or no in (mod in currentMods for mod in mods))
							keyCls = resolveKeyClass key
							$maps = $(".keyboard .key.key-#{keyCls} .maps")
							label = command.displayText or name
							iconCls = if command.icon then ' map-has-icon' else ''
							iconStyle = if command.icon then " style=\"background-image: url('icons/#{command.icon}')\"" else ''
							$maps.append("<div class='map map-command map-#{name} command-#{commandClass name}#{iconCls}' data-cmd='#{name}' title='#{label}'#{iconStyle}>#{label}</div>")
							recordCandidate keyCls, { name, label, icon: command.icon or '', kind: 'command' }

				showGlobalMaps =->
					for name, command of TheCore.commandCards.global
						if command.if
							command.if = eval("(#{command.if})") if typeof command.if is 'string'
							if not command.if.call(globalState)
								continue
						unless keys = currentHotkeys[command.hotkeyCode or name]
							continue
						for key in keys
							[mods..., key] = key.split '+'
							continue if mods and (no in (mod in mods for mod in currentMods) or no in (mod in currentMods for mod in mods))
							continue if name is 'TargetChoose' and key isnt 'LeftMouseButton'
							keyCls = resolveKeyClass key
							$maps = $(".keyboard .key.key-#{keyCls} .maps")
							unit = null
							if (m = name.match /ControlGroup\w+(\d)/)
								unit = globalState.controlGroup[m[1]]
							label = command.keyCap or command.displayText or name
							titleText = command.displayText or name
							$maps.append("<div class='map map-global map-#{name} command-#{commandClass name} #{"unit-icon unit-#{unit.name}" if unit}' data-cmd='#{name}' title='#{titleText}'>#{label}</div>")
							recordCandidate keyCls, { name, label: titleText, icon: '', kind: 'global' }

				clearMaps =->
					keyCandidatesMap = {}
					$('.keyboard .key').removeClass('has-candidates').attr('data-cand-count', '')
					$('.keyboard .map').remove()

				modKeyAttrs = {ctrlKey: 'Control', altKey: 'Alt', metaKey: 'Alt', shiftKey: 'Shift'}
				modKeys = ['Control', 'Shift', 'Alt']

				highlightModKeys =->
					$((".keyboard .key-#{key}" for key in modKeys).join ',').removeClass('selected')
					$((".keyboard .key-#{key}" for key in currentMods).join ',').addClass('selected')
					$('.keyboard .key-FN').toggleClass('selected', fnActive)
					$('.status-mods .mod-pill').removeClass('active')
					if currentMods.length is 0 and not fnActive
						$('.status-mods .mod-base').addClass('active')
					else
						for m in currentMods
							$(".status-mods .mod-pill[data-mod='#{m}']").addClass('active')
						$(".status-mods .mod-pill[data-mod='FN']").addClass('active') if fnActive

				candidateSlotKey = (keyCls)->
					unitId = if currentUnit then "#{currentUnit.race}:#{currentUnit.kind}:#{currentUnit.name}" else 'global'
					modsId = currentMods.slice().sort().join('+')
					"#{unitId}|#{modsId}|#{keyCls}"

				renderCandidateBox = (keyCls)->
					$box = $('.skill-candidates')
					list = keyCandidatesMap[keyCls]
					unless keyCls and list and list.length > 1
						$box.removeClass('visible').html('')
						return
					slotKey = candidateSlotKey keyCls
					chosenName = selectedCandidates[slotKey]
					validNames = (item.name for item in list)
					chosenName = list[0].name unless chosenName and chosenName in validNames
					keyCap = $(".keyboard .key.key-#{keyCls} .cap").first().text() or keyCls
					html = "<span class='cand-title'>[#{keyCap}] Choose skill:</span>"
					for item in list
						selCls = if item.name is chosenName then ' selected' else ''
						iconHtml = if item.icon then "<span class='cand-icon' style=\"background-image: url('icons/#{item.icon}')\"></span>" else ''
						safeTitle = item.label.replace(/'/g, '&#39;')
						html += "<div class='cand-item#{selCls}' data-key='#{keyCls}' data-cmd='#{item.name}' data-label='#{safeTitle}'>#{iconHtml}<span class='cand-label'>#{item.label}</span></div>"
					html += "<button class='cand-close' type='button' title='Close'>✕</button>"
					$box.html(html).addClass('visible')

				finalizeKeyCandidates = ->
					for keyCls, list of keyCandidatesMap
						continue unless list.length > 1
						$key = $(".keyboard .key.key-#{keyCls}")
						$key.addClass('has-candidates').attr('data-cand-count', "+#{list.length - 1}")
						slotKey = candidateSlotKey keyCls
						chosenName = selectedCandidates[slotKey]
						validNames = (item.name for item in list)
						chosenName = list[0].name unless chosenName and chosenName in validNames
						$maps = $key.find('.maps')
						$chosen = $maps.find(".map[data-cmd='#{chosenName}']").first()
						if $chosen.length
							$chosen.addClass('is-active-candidate')
							$maps.prepend($chosen)
					if activeCandidateKey
						if keyCandidatesMap[activeCandidateKey]?.length > 1
							renderCandidateBox activeCandidateKey
						else
							activeCandidateKey = null
							renderCandidateBox null
					else
						renderCandidateBox null

				showCurrentUnitMaps = ->
					do clearMaps
					if currentUnit?
						showMapsForUnit currentUnit
					do showGlobalMaps
					do finalizeKeyCandidates
					do highlightModKeys

				applyKeyboardLayout = (layoutName)->
					return unless window.keyboards[layoutName]
					TheCore.currentKeyboard = currentKeyboard = layoutName
					isHHKB = Boolean(window.keyboardMeta?[layoutName]?.hhkb) or layoutName.indexOf('HHKB') isnt -1
					fnActive = no unless isHHKB
					$('.keyboard').toggleClass('keyboard-hhkb', isHHKB)
					$('.status-mods .mod-fn').toggle(isHHKB)
					$('.keyboard .inner').html coffeecup.render(keyboardTemplate, keyboard: window.keyboards[currentKeyboard], hardcode: {touch, sizeClass, blankRow, formatKeyCap})
					$('select.keyboard-layout').val(layoutName)
					do showCurrentUnitMaps

				applyModeFilter = (mode)->
					currentMode = mode
					$('.mode-tabs .mode-tab').removeClass('selected')
					$(".mode-tabs .mode-tab[data-mode='#{mode}']").addClass('selected')
					$('.unit-commands').each ->
						$sec = $(this)
						secMode = $sec.attr('data-mode')
						if mode is 'all' or secMode is mode
							$sec.removeClass('hidden-by-mode')
						else
							$sec.addClass('hidden-by-mode')

				$('.status-mods').on 'change', 'select.keyboard-layout', ->
					layoutName = $(this).val()
					$.fn.cookie('sc2-keyboard-layout', layoutName, expires: 30)
					applyKeyboardLayout layoutName
					$(this).blur()

				$('.status-mods').on 'change', 'select.hotkey-file', ->
					hkId = $(this).val()
					$sel = $(this)
					$sel.blur()
					return unless window.hotkeyLabels[hkId]?
					TheCore.currentHotkeyFile = hkId
					$.fn.cookie('sc2-hotkey-file', hkId, expires: 30)
					fetchHotkeyFile hkId, (txt, ok)->
						return unless TheCore.currentHotkeyFile is hkId
						unless ok
							sendMessage "Could not load #{window.hotkeyLabels[hkId] or hkId}"
							return
						TheCore.currentHotkeysText = txt
						TheCore.currentHotkeys = currentHotkeys = loadHotkeys txt
						do showCurrentUnitMaps
						sendMessage "Hotkeys: #{window.hotkeyLabels[hkId] or hkId}"

				$('.races-icons').on 'click', '.race-icon', ->
					$icon = $(this)
					race = (@className.match /race-icon race-(\w+)/)[1]
					$('.race-commands').addClass('hide')
					$('.races-icons .race-icon').removeClass('selected')
					$icon.addClass 'selected'
					$(".race-commands.race-#{race}").removeClass('hide')
					$first = $(".race-commands.race-#{race} .unit-commands:not(.hidden-by-mode) .unit-icon").first()
					$first = $(".race-commands.race-#{race} .unit-icon").first() unless $first.length
					$first.click() if $first.length

				$('.races-icons').on 'click', '.mode-tab', ->
					mode = $(this).attr('data-mode')
					applyModeFilter mode
					$visibleSelected = $('.race-commands:not(.hide) .unit-commands:not(.hidden-by-mode) .unit-icon.selected')
					unless $visibleSelected.length
						$first = $('.race-commands:not(.hide) .unit-commands:not(.hidden-by-mode) .unit-icon').first()
						$first.click() if $first.length

				$('.races-commands').on 'click', '.unit-icon', ->
					$el = $(this)
					globalState.select Unit.fromIcon $el
					sendMessage "Select #{currentUnit.displayText}"

				globalState.select =(unit)->
					return unless unit
					$el = unit.icon
					$('.races-commands .unit-icon.selected').removeClass 'selected'
					$el.addClass 'selected'
					@currentUnit = currentUnit = unit
					activeCandidateKey = null
					meta = TheCore.groupMeta[unit.kind]
					labelPrefix = if meta then "#{unit.race} · #{meta.label}" else unit.race
					$('.selected-unit-label').text "#{labelPrefix} — #{unit.displayText}"
					do showCurrentUnitMaps

				globalState.selectNew =(args...)->
					@select new Unit(args...)

				$('.status-mods').on 'click', '.mod-pill', ->
					mod = $(this).attr('data-mod')
					if mod is 'base'
						latchedMods = []
						fnActive = no
					else if mod is 'FN'
						fnActive = not fnActive
					else if mod in latchedMods
						latchedMods.splice(latchedMods.indexOf(mod), 1)
					else
						latchedMods.push mod
					do recomputeMods
					do showCurrentUnitMaps

				$('.keyboard').on 'mouseenter', '.key', ->
					$maps = $(this).find('.map')
					if $maps.length
						tips = []
						$maps.each ->
							t = $(this).attr('title')
							tips.push t if t and not (t in tips)
						$('.status-left').text(tips.join('  |  ')) if tips.length

				$('.keyboard').on 'mouseleave', '.key', ->
					$('.status-left').text('Select a unit or building below (click Shift / Ctrl / Alt keys or hold them on your keyboard to view modifier layers)')

				triggerKeyMaps = ($key)->
					for map in $key.find('.map')
						if m = map.className.match /map-global map-(\w+)/
							continue if m[1] in ['Select', 'Interact', 'TargetChoose']
							command = TheCore.commandCards.global[m[1]]
							if command?.on
								command.on = eval("(#{command.on})") if typeof command.on is 'string'
								command.on.call(globalState)
							sendMessage command.displayText or m[1].replace /([a-z])([A-Z])/g, '$1 $2'
						else if m = map.className.match /map-command map-(\w+)/
							command = currentUnit?.commands[m[1]]
							command.on.call currentUnit if command?.on
							sendMessage command?.displayText or m[1].replace /([a-z])([A-Z])/g, '$1 $2'
						break

				$('.skill-candidates').on 'click', '.cand-item', (e)->
					e.stopPropagation()
					$it = $(this)
					keyCls = $it.attr('data-key')
					cmdName = $it.attr('data-cmd')
					label = $it.attr('data-label') or cmdName
					return unless keyCls and cmdName
					selectedCandidates[candidateSlotKey(keyCls)] = cmdName
					activeCandidateKey = keyCls
					do showCurrentUnitMaps
					sendMessage "Selected #{label}"

				$('.skill-candidates').on 'click', '.cand-close', (e)->
					e.stopPropagation()
					activeCandidateKey = null
					renderCandidateBox null

				keyPress = (key)->
					return if not key or key is 'void'
					if key is 'FN'
						fnActive = not fnActive
						do showCurrentUnitMaps
					else if key in modKeys
						if key in latchedMods
							latchedMods.splice(latchedMods.indexOf(key), 1)
						else
							latchedMods.push key
						do recomputeMods
						do showCurrentUnitMaps
					else
						$key = $(".keyboard .key-#{key}").addClass('selected')
						triggerKeyMaps $key
						do showCurrentUnitMaps
						if keyCandidatesMap[key]?.length > 1
							activeCandidateKey = key
							renderCandidateBox key

				keyRelease = (key)->
					return if not key or key is 'void' or key in modKeys or key is 'FN'
					$(".keyboard .key-#{key}").removeClass('selected')

				eventToRawKey = (e)->
					if e.key
						return 'ESC' if e.key is 'Escape'
						return 'BACKSPACE' if e.key is 'Backspace'
						return 'ENTER' if e.key is 'Enter'
						return 'TAB' if e.key is 'Tab'
						return 'SPACE' if e.key is ' '
						return e.key if e.key.length is 1
					(keyCodeMaps[currentKeyboard] or keyCodeMaps['default'])[e.keyCode]

				$(window).on 'keydown keyup', (e)->
					return if $(e.target).is('select, input, textarea')
					heldMods = (key for attr, key of modKeyAttrs when e[attr])
					do recomputeMods
					do highlightModKeys
					rawKey = eventToRawKey e
					key = resolveKeyClass(rawKey?.toUpperCase())
					if rawKey and key not in modKeys and key.match /^\w+$/
						if e.type is 'keydown'
							$key = $(".keyboard .key-#{key}").addClass('selected')
							triggerKeyMaps $key
						else
							$(".keyboard .key-#{key}").removeClass('selected')
					e.preventDefault() if rawKey
					do showCurrentUnitMaps
					if rawKey and e.type is 'keydown' and key not in modKeys and key.match(/^\w+$/) and keyCandidatesMap[key]?.length > 1
						activeCandidateKey = key
						renderCandidateBox key

				$('.keyboard').on 'mousedown', '.key', (e)->
					e.stopPropagation()
					key = @className.match(/key key-(\w+)/)?[1]
					keyPress key
				$('.keyboard').on 'mouseup', '.key', (e)->
					e.stopPropagation()
					key = @className.match(/key key-(\w+)/)?[1]
					keyRelease key

				mouseButtons = ("#{which}MouseButton" for which in [null, 'Left', 'Middle', 'Right', 'Forward', 'Back'])
				$('body').on 'contextmenu', (e)->
					false unless currentMods.length > 0

				applyKeyboardLayout currentKeyboard
				applyModeFilter 'all'
				$(".race-icon.race-Protoss").click()
				do showCurrentUnitMaps
