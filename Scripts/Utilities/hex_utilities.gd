class_name HexUtilities

static func distance(a: Vector2i, b: Vector2i) -> int:
	return (abs(a.y - b.y) + abs(a.y + a.x - b.y - b.x) + abs(a.x-b.x)) / 2

enum DIRECTION {NORTHWEST,
		NORTHEAST,
		EAST,
		SOUTHEAST,
		SOUTHWEST,
		WEST,}

static var NEIGHBORS = {DIRECTION.NORTHWEST: Vector2i(0,-1),
DIRECTION.NORTHEAST: Vector2i(1,-1),
DIRECTION.EAST: Vector2i(1,0),
DIRECTION.SOUTHEAST: Vector2i(0,1),
DIRECTION.SOUTHWEST: Vector2i(-1,1),
DIRECTION.WEST: Vector2i(-1,0),}
