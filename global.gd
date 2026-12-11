extends Node

var start_time = 0
var finish_time = 0
var bumps = 0
var won = false

func seconds():
	var end = Time.get_ticks_msec()
	if won:
		end = finish_time
	return snapped((end - start_time) / 1000.0, 0.01)

func reset():
	start_time = Time.get_ticks_msec()
	bumps = 0
	won = false
