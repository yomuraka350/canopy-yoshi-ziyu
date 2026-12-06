extends CanvasLayer

@onready var hearts_bar: TextureProgressBar = $HeartsBar
@onready var coin_label: Label = $Label

func set_hp(value: int):
	hearts_bar.value = value

func set_coins(value: int):
	coin_label.text = "x %d" % value
