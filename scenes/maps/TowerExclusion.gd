extends TileMap
var aStar


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	var size = self.get_used_rect().size
	aStar = AStar2D.new()
	aStar.reserve_space(size.x * size.y)
	
	for i in range(-1, size.x):
		for j in range(-1, size.y):
			var idx = getAStarCellId(Vector2(i,j))
			aStar.add_point(idx, map_to_world(Vector2(i,j)) + cell_size/2)
	
	for i in range(-1, size.x):
		for j in range(-1, size.y):
			var cell = get_cellv(Vector2(i,j))
			if cell!=-1:
				var idx=getAStarCellId(Vector2(i,j))
				for vNeighborCell in getNeighbours(i,j,cell):
					var idxNeighbor=getAStarCellId(vNeighborCell)
					if aStar.has_point(idxNeighbor):
						aStar.connect_points(idx, idxNeighbor, false)


func getNeighbours(i:int, j:int, cell:int):
	var north = Vector2(i,j-1)
	var south = Vector2(i,j+1)
	var east = Vector2(i+1,j)
	var west = Vector2(i-1,j)
	
	match (cell):
		1:
			return [east, west]
		2:
			return [east, west, south]
		3:
			return [north, east, south, west]
		4:
			return [north, south]
		5:
			return [north, east, west]
		6:
			return [south, east]
		7:
			return [north, east]
		8:
			return [west, south]
		9:
			return [north, west]
		10:
			return [north, west, south]
		11:
			return [north, east, south]

func getAStarPath(vStartPosition:Vector2,vTargetPosition:Vector2):
	var vCellStart = world_to_map(vStartPosition)
	var idxStart=getAStarCellId(vCellStart)
	var vCellTarget = world_to_map(vTargetPosition)
	var idxTarget=getAStarCellId(vCellTarget)

	 # Just a small check to see if both points are in the grid
	if aStar.has_point(idxStart) and aStar.has_point(idxTarget):
		return Array(aStar.get_point_path(idxStart, idxTarget))
	return []

func occupyAStarCell(vGlobalPosition:Vector2):
	var vCell:=self.world_to_map(vGlobalPosition)
	var idx:=getAStarCellId(vCell)
	if aStar.has_point(idx):
		aStar.set_point_disabled(idx, true)

func freeAStarCell(vGlobalPosition:Vector2):
	var vCell:=self.world_to_map(vGlobalPosition)
	var idx:=getAStarCellId(vCell)
	if aStar.has_point(idx):
		aStar.set_point_disabled(idx, false)

func getAStarCellId(vCell:Vector2)->int:
	return int((vCell.y+1)+(vCell.x+1)*self.get_used_rect().size.y)

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
