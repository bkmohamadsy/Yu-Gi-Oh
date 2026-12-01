class_name MsvcRand
extends RefCounted





var holdrand: = 0


func srand(seed: int) -> void :
	holdrand = seed & 4294967295


func rand() -> int:
	holdrand = (holdrand * 214013 + 2531011) & 4294967295
	return (holdrand >> 16) & 32767
