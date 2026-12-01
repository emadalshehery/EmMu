extends Node

# Autoload singleton — survives scene reloads (i.e. survives dying),
# only resets when the game itself is closed.

var has_wall_jump = false
var checkpoint = null   # Vector2 once a checkpoint is taken, null before that
