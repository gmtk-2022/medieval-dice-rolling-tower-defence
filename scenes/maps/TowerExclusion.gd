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
			if get_cellv(Vector2(i,j))!=-1:
				var idx=getAStarCellId(Vector2(i,j))
				for vNeighborCell in [Vector2(i,j-1),Vector2(i,j+1),Vector2(i-1,j),Vector2(i+1,j)]:
					var idxNeighbor=getAStarCellId(vNeighborCell)
					if aStar.has_point(idxNeighbor):
						aStar.connect_points(idx, idxNeighbor, false)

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
