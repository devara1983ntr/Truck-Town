class_name Jobs
## Job definitions. Positions are (x, z) world metres on the town's road meshes.
## "route" is the driving line used by the automated completion test (not shown in game).

const LIST := [
	{
		"id": "loop", "name": "Town Loop", "type": "checkpoint", "limit": 90.0,
		"brief": "Drive through all 6 gates around the town before time runs out.",
		"points": [Vector2(0, 14.6), Vector2(-39.7, 2), Vector2(-18, -23), Vector2(3.3, -15), Vector2(14, 5), Vector2(30.5, 14.6)],
		"route": [Vector2(0, 14.6), Vector2(-18, 14.6), Vector2(-30, 14.4), Vector2(-36.5, 13), Vector2(-39.4, 8), Vector2(-39.7, 2), Vector2(-39.7, -12), Vector2(-36.5, -17), Vector2(-28, -18.7), Vector2(-18, -23), Vector2(-8, -26.5), Vector2(0, -26.8), Vector2(3.3, -22), Vector2(3.3, -15), Vector2(3, -7), Vector2(8, -6.3), Vector2(11.3, -5.6), Vector2(13.2, -3.8), Vector2(14, -1.5), Vector2(14, 3), Vector2(14, 5), Vector2(14, 11), Vector2(16, 14), Vector2(20, 14.8), Vector2(30.5, 14.6)],
	},
	{
		"id": "sprint", "name": "West Sprint", "type": "checkpoint", "limit": 50.0,
		"brief": "A short dash west. Pass 3 gates and brake for the corner.",
		"points": [Vector2(-10, 14.6), Vector2(-36.5, 13), Vector2(-39.7, -10)],
		"route": [Vector2(-10, 14.6), Vector2(-29, 14.6), Vector2(-36.5, 13), Vector2(-39.4, 7), Vector2(-39.7, -10)],
	},
	{
		"id": "plaza", "name": "Plaza Delivery", "type": "delivery", "limit": 150.0,
		"brief": "Stop at the pickup on the west street, take the north road round, deliver to the plaza.",
		"points": [Vector2(-23, 14.6), Vector2(41, -11)],
		"route": [Vector2(0, 14.6), Vector2(-23, 14.6), Vector2(-30, 14.4), Vector2(-36.5, 13), Vector2(-39.4, 8), Vector2(-39.7, 2), Vector2(-39.7, -12), Vector2(-36.5, -17), Vector2(-28, -18.7), Vector2(-18, -23), Vector2(-8, -26.5), Vector2(0, -26.8), Vector2(3.3, -22), Vector2(3.3, -15), Vector2(3, -7), Vector2(8, -6.3), Vector2(11.3, -5.6), Vector2(13.2, -3.8), Vector2(14, -1.5), Vector2(14, 3), Vector2(14, 5), Vector2(14, 11), Vector2(16, 14), Vector2(22, 14.8), Vector2(29, 13.5), Vector2(30.7, 9), Vector2(30.7, 2), Vector2(36, -2), Vector2(40, -6), Vector2(41, -11)],
	},
	{
		"id": "west", "name": "West Side Delivery", "type": "delivery", "limit": 120.0,
		"brief": "Collect at the south-west yard, deliver to the far west street.",
		"points": [Vector2(-18.5, 21), Vector2(-39.7, -6)],
		"route": [Vector2(20, 14.6), Vector2(0, 14.8), Vector2(-13, 15), Vector2(-18, 17.5), Vector2(-18.5, 21), Vector2(-18, 17), Vector2(-24, 14.6), Vector2(-30, 14.4), Vector2(-36.5, 13), Vector2(-39.4, 8), Vector2(-39.7, -6)],
	},
	{
		"id": "park_plaza", "name": "Plaza Parking", "type": "parking", "limit": 90.0,
		"brief": "Drive to the back of the plaza and stop fully inside the marked bay.",
		"points": [Vector2(41, -18)],
		"route": [Vector2(30.7, 13), Vector2(30.7, 8), Vector2(30.7, 2), Vector2(36, -2), Vector2(40, -8), Vector2(41, -18)],
	},
	{
		"id": "park_south", "name": "South Yard Parking", "type": "parking", "limit": 60.0,
		"brief": "Turn into the south-west yard and stop fully inside the bay.",
		"points": [Vector2(-7.5, 22.5)],
		"route": [Vector2(20, 14.6), Vector2(0, 14.8), Vector2(-9, 16), Vector2(-8, 19), Vector2(-7.5, 22.5)],
	},
]


static func find(id: String) -> Dictionary:
	for job: Dictionary in LIST:
		if job.id == id:
			return job
	return {}
