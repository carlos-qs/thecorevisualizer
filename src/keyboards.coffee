fs = require 'fs'
path = require 'path'

layoutsDir = path.resolve process.cwd(), 'custom_layouts'

exports.keyboards = keyboards = {}
exports.keyboardLabels = keyboardLabels = {}
exports.keyboardMeta = keyboardMeta = {}

rawLayouts = {}

walkLayouts = (dir, relDir = '') ->
	return unless fs.existsSync dir
	for entry in fs.readdirSync dir
		fullPath = path.join dir, entry
		stat = fs.statSync fullPath
		if stat.isDirectory()
			nextRel = if relDir then "#{relDir}/#{entry}" else entry
			walkLayouts fullPath, nextRel
		else if entry.endsWith('.json') and entry isnt 'index.json'
			relPath = if relDir then "#{relDir}/#{entry}" else entry
			id = relPath.replace /\.json$/i, ''
			baseName = entry.replace /\.json$/i, ''
			data = JSON.parse fs.readFileSync(fullPath, 'utf8')
			displayBase = data.name or baseName
			label = if relDir then "#{relDir}/#{displayBase}" else displayBase
			rawLayouts[id] =
				rows: data.rows or data
				label: label
				hhkb: if data.hhkb? then Boolean(data.hhkb) else id.indexOf('HHKB') isnt -1

walkLayouts layoutsDir

sortedIds = Object.keys(rawLayouts).sort (a, b) ->
	return -1 if a is 'HHKB_USColemak'
	return 1 if b is 'HHKB_USColemak'
	aSub = a.indexOf('/') isnt -1
	bSub = b.indexOf('/') isnt -1
	return -1 if not aSub and bSub
	return 1 if aSub and not bSub
	a.localeCompare b

for id in sortedIds
	entry = rawLayouts[id]
	keyboards[id] = entry.rows
	keyboardLabels[id] = entry.label
	keyboardMeta[id] =
		name: entry.label
		hhkb: entry.hhkb

baseKeyCodeMap = {8:'BACKSPACE',27:'ESC',9:'TAB',16:'SHIFT',17:'CTRL',18:'ALT',32:'SPACE',13:'ENTER',46:'BACKSPACE',"48":"0","49":"1","50":"2","51":"3","52":"4","53":"5","54":"6","55":"7","56":"8","57":"9",59:';',"65":"a","66":"b","67":"c","68":"d","69":"e","70":"f","71":"g","72":"h","73":"i","74":"j","75":"k","76":"l","77":"m","78":"n","79":"o","80":"p","81":"q","82":"r","83":"s","84":"t","85":"u","86":"v","87":"w","88":"x","89":"y","90":"z","186":";","187":"=","188":",","189":"-","190":".","191":"/","192":"`","219":"[","220":"\\","221":"]","222":"'",112:'F1',113:'F2',114:'F3',115:'F4',116:'F5',117:'F6',118:'F7',119:'F8',120:'F9',121:'F10',122:'F11',123:'F12'}

exports.keyCodeMaps = keyCodeMaps = {}
keyCodeMaps[k] = baseKeyCodeMap for k of keyboards
keyCodeMaps['default'] = baseKeyCodeMap
