extends Node

var levels = [
	{
		"chapterName": "Chapter 1: 3X3",
		"cube": "CUBE3X3",
		"tournament": {
			"name": "School Tournament",
			"required_stars": 50,
			"1_place": ["PYRAMINX", "AXIS", "MIRROR"],
			"2_place": ["PYRAMINX", "AXIS"],
			"3_place": ["PYRAMINX"],
			"n_place": [],
		},
		"levels": [
			{
				"level": 1,
				"levelName": "RIGHT (R) NOTATION",
				"alg": "R R' R2"
			},
			{
				"level": 2,
				"levelName": "UP (U) NOTATION",
				"alg": "U U' U2"
			},
			{
				"level": 3,
				"levelName": "FRONT (F) NOTATION",
				"alg": "F F' F2"
			},
			{
				"level": 4,
				"levelName": "LEFT (L) NOTATION",
				"alg": "L L' L2"
			},
			{
				"level": 5,
				"levelName": "DOWN (D) NOTATION",
				"alg": "D D' D2"
			},
			{
				"level": 6,
				"levelName": "BACK (B) NOTATION",
				"alg": "B B' B2"
			},
			{
				"level": 7,
				"levelName": "White Corner: White Facing Right",
				"alg": "R U R' U'"
			},
			{
				"level": 8,
				"levelName": "White Corner: White Facing Front",
				"alg": "U R U' R'"
			},
			{
				"level": 9,
				"levelName": "White Corner: White Facing Up",
				"alg": "(R U R' U') (R U R' U') (R U R' U')"
			},
			{
				"level": 10,
				"levelName": "Edge: Right Side",
				"alg": "(U R U' R') (U' L' U L)"
			},
			{
				"level": 11,
				"levelName": "Edge: Left Side",
				"alg": "(U' L' U L) (U R U' R')"
			},
			{
				"level": 12,
				"levelName": "Yellow Cross Line Case",
				"alg": "F (R U R' U') F'"
			},
			{
				"level": 13,
				"levelName": "Yellow Cross J Case",
				"alg": "F (R U R' U') F'"
			},
			{
				"level": 14,
				"levelName": "Yellow Cross Point Case",
				"alg": "F (R U R' U') F'"
			},
			{
				"level": 15,
				"levelName": "Yellow Cross: Correct Placement",
				"alg": "(R U R' U) (R U2 R')"
			},
			{
				"level": 16,
				"levelName": "Yellow Corners: Permutation A",
				"alg": "(U R U' L') (U R' U' L)"
			},
			{
				"level": 17,
				"levelName": "Yellow Corners: Permutation B",
				"alg": "(U R U' L') (U R' U' L)"
			},
			{
				"level": 18,
				"levelName": "Yellow Corners: Orientation",
				"alg": "(R U R' U') (R U R' U') (R U R' U')"
			},
			{
				"level": 19,
				"levelName": "Final Layer: T Permutation",
				"alg": "(R U R' U') (R' F R2 U' R' U') (R U R' F')"
			},
			{
				"level": 20,
				"levelName": "Final Layer: Y Permutation",
				"alg": "F R U' R' U' R U R' F' R U R' U' R' F R F'"
			},
			{
				"level": 21,
				"levelName": "Final Layer: J Permutation",
				"alg": "(R U R' F') (R U R' U') (R' F R2 U' R' U')"
			},
			{
				"level": 22,
				"levelName": "Final Layer: E Permutation",
				"alg": "(U R U' L') (U R' U' L) (U R U' L') (U R' U' L)"
			},
			{
				"level": 23,
				"levelName": "Final Layer: U Permutation",
				"alg": "(R U' R U R U R U') (R' U' R2)"
			},
			{
				"level": 24,
				"levelName": "Final Layer: Z Permutation",
				"alg": "(U2 R' U2 R' U' R U R' U R' U' R U2)"
			},
			{
				"level": 25,
				"levelName": "Final Layer: H Permutation",
				"alg": "(R2 U2) (R U2) (R2 U2) (R2 U2)"
			}
		]
	},
	{
		"chapterName": "Chapter 2: PYRAMINX",
		"cube": "PYRAMINX",
		"tournament": {
			"name": "V First Tournament",
			"required_stars": 100,
			"1_place": ["CUBE2X2", "MASTERMORPHIX", "MIRROR PYRAMINX"],
			"2_place": ["CUBE2X2", "MASTERMORPHIX",],
			"3_place": ["CUBE2X2"],
			"n_place": [],
		},
		"levels": [
			{
				"level": 1,
				"levelName": "Vertex Rotation",
				"alg": "U U'"
			},
			{
				"level": 2,
				"levelName": "Top Edge Placement",
				"alg": "R U R' U R U2 R'"
			},
			{
				"level": 3,
				"levelName": "Edge Permutation",
				"alg": "U R U' L' U R' U' L"
			},
			{
				"level": 4,
				"levelName": "Edge Orientation Fix",
				"alg": "R U R' U R U2 R'"
			},
			{
				"level": 5,
				"levelName": "Flip Two Edges",
				"alg": "R U R' U R U R'"
			},
			{
				"level": 6,
				"levelName": "Cycle Three Edges",
				"alg": "U R U' L' U R' U' L"
			},
			{
				"level": 7,
				"levelName": "Corner Permutation",
				"alg": "L' U L U L' U' L"
			},
			{
				"level": 8,
				"levelName": "Three-Corner Swap",
				"alg": "R U' R' U' R U R'"
			},
			{
				"level": 9,
				"levelName": "Edge Swap",
				"alg": "U R U R' U R U2 R'"
			},
			{
				"level": 10,
				"levelName": "Last Layer Flip",
				"alg": "L' U' L U' L' U2 L"
			},
			{
				"level": 11,
				"levelName": "Keyhole Method Edge Swap",
				"alg": "U' R U R' U R U' R'"
			},
			{
				"level": 12,
				"levelName": "Keyhole Corner Swap",
				"alg": "L' U' L U' L' U2 L"
			},
			{
				"level": 13,
				"levelName": "L4E Case 1",
				"alg": "R U' R' U' R U R' U R U' R'"
			},
			{
				"level": 14,
				"levelName": "L4E Case 2",
				"alg": "U R U2 R' U R U R'"
			},
			{
				"level": 15,
				"levelName": "L4E Case 3",
				"alg": "R' U' R U' R' U R"
			},
			{
				"level": 16,
				"levelName": "Oka Edge Swap",
				"alg": "U' L' U' L U' L' U2 L"
			},
			{
				"level": 17,
				"levelName": "Oka Corner Flip",
				"alg": "R' U' R U' R' U2 R"
			},
			{
				"level": 18,
				"levelName": "V-First Permutation",
				"alg": "U R U' R' U R U R'"
			},
			{
				"level": 19,
				"levelName": "V-First Edge Flip",
				"alg": "L' U' L U' L' U2 L"
			},
			{
				"level": 20,
				"levelName": "V-First 3-Cycle",
				"alg": "U R U' L' U R' U' L"
			},
			{
				"level": 21,
				"levelName": "L4E Advanced Case 1",
				"alg": "U' R U' R' U' R U2 R'"
			},
			{
				"level": 22,
				"levelName": "L4E Advanced Case 2",
				"alg": "R U R' U R U' R' U R U' R'"
			},
			{
				"level": 23,
				"levelName": "Last Layer Full Permutation",
				"alg": "U R U R' U R U2 R'"
			},
			{
				"level": 24,
				"levelName": "Last Layer 4-Edge Swap",
				"alg": "U R U' L' U R' U' L U' R U R'"
			},
			{
				"level": 25,
				"levelName": "Final Step Edge Flip",
				"alg": "L' U' L U' L' U2 L"
			}
		]
	},
	{
		"chapterName": "Chapter 3: 2X2",
		"cube": "CUBE2X2",
		"tournament": {
			"name": "2X2 Tournament",
			"required_stars": 150,
			"1_place": ["CUBE4X4", "DINO", "2X2X3"],
			"2_place": ["CUBE4X4", "DINO"],
			"3_place": ["CUBE4X4"],
			"n_place": [],
		},
		"levels": [
			{
				"level": 1,
				"levelName": "OLL 1",
				"alg": "R U R' U' R U2 R'"
			},
			{
				"level": 2,
				"levelName": "OLL 2",
				"alg": "R U2 R' U' R U' R'"
			},
			{
				"level": 3,
				"levelName": "OLL 3",
				"alg": "U R U' R' U' F R U R' U' F'"
			},
			{
				"level": 4,
				"levelName": "OLL 4",
				"alg": "R2 U2 R U2 R2"
			},
			{
				"level": 5,
				"levelName": "OLL 5",
				"alg": "R U2 R2 U' R2 U' R2 U2 R"
			},
			{
				"level": 6,
				"levelName": "OLL 6",
				"alg": "F R U R' U' R U R' F'"
			},
			{
				"level": 7,
				"levelName": "OLL 7",
				"alg": "L' U' L U R U' L' U"
			},
			{
				"level": 8,
				"levelName": "CLL 1 (A Case)",
				"alg": "R U2 R' U' R U' R'"
			},
			{
				"level": 9,
				"levelName": "CLL 2 (A Case)",
				"alg": "R' U' R' U' R' U2 R"
			},
			{
				"level": 10,
				"levelName": "CLL 3 (A Case)",
				"alg": "R U R' U' R' U2 R"
			},
			{
				"level": 11,
				"levelName": "CLL 4 (A Case)",
				"alg": "R' U' R' U' R' U2 R"
			},
			{
				"level": 12,
				"levelName": "CLL 5 (B Case)",
				"alg": "R U' R U R U R'"
			},
			{
				"level": 13,
				"levelName": "CLL 6 (B Case)",
				"alg": "R U R' U R' U' R"
			},
			{
				"level": 14,
				"levelName": "CLL 7 (B Case)",
				"alg": "R' U' R' U' R' U R"
			},
			{
				"level": 15,
				"levelName": "PBL 1",
				"alg": "R2 U2 R U R' U R U2 R2"
			},
			{
				"level": 16,
				"levelName": "PBL 2",
				"alg": "R2 F2 R2"
			},
			{
				"level": 17,
				"levelName": "PBL 3",
				"alg": "R U R' U' R' F R F' R U R'"
			},
			{
				"level": 18,
				"levelName": "Ortega 1 (OLL) - Diagonal Swap",
				"alg": "F R U R' U' R U R' U' F'"
			},
			{
				"level": 19,
				"levelName": "Ortega 2 (OLL) - Adjacent Swap",
				"alg": "R U2 R2 U' R2 U' R2 U2 R"
			},
			{
				"level": 20,
				"levelName": "Ortega 3 (PBL) - Permutation",
				"alg": "R2 U' R2 U2 F2 U' R2"
			}
		]
	},
	{
		"chapterName": "Chapter 5: 4X4",
		"cube": "CUBE4X4",
		"tournament": {
			"name": "Big Cube Tournament",
			"required_stars": 210,
			"1_place": ["SKEWB","CUBE5X5","MEGAMINX"],
			"2_place": ["SKEWB","CUBE5X5"],
			"3_place": ["SKEWB"],
			"n_place": [],
		},
		  "levels": [
			{
			  "level": 1,
			  "levelName": "R",
			  "alg": "R R'"
			},
			{
			  "level": 2,
			  "levelName": "L",
			  "alg": "L L'"
			},
			{
			  "level": 3,
			  "levelName": "U",
			  "alg": "U U'"
			},
			{
			  "level": 4,
			  "levelName": "Two swapped edges",
			  "alg": "U R U R' U R U2 R'"
			},
			{
			  "level": 5,
			  "levelName": "Two swapped corners",
			  "alg": "U' L' U' L U' L' U2 L"
			},
			{
			  "level": 6,
			  "levelName": "Two edges and one corner misplaced",
			  "alg": "R U R' U R U' R'"
			},
			{
			  "level": 7,
			  "levelName": "Three misoriented corners",
			  "alg": "R U R' U R U2 R'"
			},
			{
			  "level": 8,
			  "levelName": "Three misoriented edges",
			  "alg": "U R U' L' U R' U' L"
			},
			{
			  "level": 9,
			  "levelName": "Last layer scrambled",
			  "alg": "R U R' U R U2 R'"
			},
			{
			  "level": 10,
			  "levelName": "PLL 1 (Edge Swap)",
			  "alg": "U R' L F' L' F R U'"
			},
			{
			  "level": 11,
			  "levelName": "PLL 2 (Edge Cycle)",
			  "alg": "U R' U' L' U' R U' L"
			},
			{
			  "level": 12,
			  "levelName": "PLL 3 (Last Layer Orientation)",
			  "alg": "R' U' R' U' R' U' R'"
			},
			{
			  "level": 13,
			  "levelName": "PLL 4 (Edge Orientation)",
			  "alg": "R' L F L' F' R"
			},
			{
			  "level": 14,
			  "levelName": "PLL 5 (Corner Swap)",
			  "alg": "U' R' F' R' F R U"
			},
			{
			  "level": 15,
			  "levelName": "PLL 6 (Diagonal Swap)",
			  "alg": "U' R' U' R U' R' U2 R"
			},
			{
			  "level": 16,
			  "levelName": "Last layer edge permutation",
			  "alg": "U' R' U R' U' R U"
			}
		  ]
	},
	{
		"chapterName": "Chapter 5: Final Solve",
		"cube": "CUBE3X3",
		"tournament": {
			"name": "World Championship",
			"required_stars": 300,
			"1_place": ["SQUARE-1", "GHOST3X3", "TIMEMACHINE3X3"],
			"2_place": ["SQUARE-1", "GHOST3X3", ],
			"3_place": ["SQUARE-1", ],
			"n_place": [],
		},
		"levels": [
			{
				"level": 1,
				"levelName": "ZBLL 1 (Case A)",
				"alg": "R2 U' R' U' R U R' U R U' R' U R"
			},
			{
				"level": 2,
				"levelName": "ZBLL 2 (Case B)",
				"alg": "R' U' R' U' R' U2 R' U' R2 U R U' R"
			},
			{
				"level": 3,
				"levelName": "ZBLL 3 (Case C)",
				"alg": "R' U' R' U R' U' R2 U' R U2 R2"
			},
			{
				"level": 4,
				"levelName": "ZBLL 4 (Case D)",
				"alg": "R' U2 R2 U R2 U R' U R' U' R2"
			},
			{
				"level": 5,
				"levelName": "ZBLL 5 (Case E)",
				"alg": "R' U2 R2 U' R2 U' R' U' R' U R2"
			},
			{
				"level": 6,
				"levelName": "ZBLL 6 (Case F)",
				"alg": "R' U' R' U R2 U' R' U R' U2 R"
			},
			{
				"level": 7,
				"levelName": "ZBLL 7 (Case G)",
				"alg": "R' U' R' U R' U2 R' U' R2 U R U' R"
			},
			{
				"level": 8,
				"levelName": "Winter Variation 1",
				"alg": "U R' U' R' D' R U2 R' D R' U R"
			},
			{
				"level": 9,
				"levelName": "Winter Variation 2",
				"alg": "U' R U' R' U2 R' D' R U2 R' D R"
			},
			{
				"level": 10,
				"levelName": "Winter Variation 3",
				"alg": "R U' R' U' R U2 R' U2 R' U' R U' R' U2 R"
			},
			{
				"level": 11,
				"levelName": "Winter Variation 4",
				"alg": "R U R' U' R' U2 R' U2 R U' R' U R"
			},
			{
				"level": 12,
				"levelName": "PLL T (Advanced)",
				"alg": "R U' R U R U R U' R' U' R2"
			},
			{
				"level": 13,
				"levelName": "PLL Jb (Advanced)",
				"alg": "R U' R U R U R U' R' U' R2"
			},
			{
				"level": 14,
				"levelName": "PLL Ja (Advanced)",
				"alg": "R2 U' R' U' R' U' R' U2 R U' R"
			},
			{
				"level": 15,
				"levelName": "PLL Y (Advanced)",
				"alg": "F R U' R' U' R U R' U' R U R' F'"
			},
			{
				"level": 16,
				"levelName": "OLL 1 (Advanced)",
				"alg": "R2 D' R U2 R' D R' U2 R"
			},
			{
				"level": 17,
				"levelName": "OLL 2 (Advanced)",
				"alg": "R' U2 R' D' R U2 R' D R' U' R"
			},
			{
				"level": 18,
				"levelName": "OLL 3 (Advanced)",
				"alg": "F R U' R' U' R U R' U' R' U' F'"
			},
			{
				"level": 19,
				"levelName": "OLL 4 (Advanced)",
				"alg": "R' U2 R' D' R U2 R' D R' U' R"
			},
			{
				"level": 20,
				"levelName": "F2L Case 1",
				"alg": "R U R' U R' U' R' U R"
			},
			{
				"level": 21,
				"levelName": "F2L Case 2",
				"alg": "U' L' U' L U L' U2 L"
			},
			{
				"level": 22,
				"levelName": "F2L Case 3",
				"alg": "R' U2 R U' R' U' R"
			},
			{
				"level": 23,
				"levelName": "F2L Case 4",
				"alg": "R' U2 R2 U' R2 U' R2 U R2"
			},
			{
				"level": 24,
				"levelName": "F2L Case 5",
				"alg": "R U R' U R U2 R'"
			},
			{
				"level": 25,
				"levelName": "F2L Case 6",
				"alg": "U' L' U' L U' L' U2 L"
			}
		]
	},
]

var cubes = [
	{
		#promedio 2.52 con todas las cartas
		#promedio 12.93 sin cartas 
		"name": "CUBE3X3",
		"scrambled_image": "res://assets/images/cube3x3/scrambledcube.png",
		"solved_image": "res://assets/images/cube3x3/solved.png",
		"initial_tournament_moves_qty" : 25,
		"moves" : [
			{
				"move":"R",
				"tail_position":{"x":300,"y":800},
				"head_position":{"x":300,"y":500},
			},
			{
				"move":"U",
				"tail_position":{"x":370,"y":600},
				"head_position":{"x":30,"y":500},
			},
			{
				"move":"F",
				"tail_position":{"x":400,"y":450},
				"head_position":{"x":400,"y":900},
			},
			{
				"move":"L",
				"tail_position":{"x":80,"y":580},
				"head_position":{"x":80,"y":970},
			},
			{
				"move":"D",
				"tail_position":{"x":70,"y":680},
				"head_position":{"x":360,"y":870},
			},
			{
				"move":"B",
				"tail_position":{"x":620,"y":1000},
				"head_position":{"x":650,"y":550},
			},
		],
	},
	{
		# promedio sin cartas 6
		#promedio con todas las cartas 0.97
		"name": "PYRAMINX",
		"scrambled_image": "res://assets/images/pyraminx/1.png",
		"solved_image": "res://assets/images/pyraminx/5.png",
		"initial_tournament_moves_qty" : 12,
		"moves" : [
			{
				"move":"R",
				"tail_position":{"x":250,"y":1030},
				"head_position":{"x":530,"y":650},
			},
			{
				"move":"L",
				"tail_position":{"x":250,"y":650},
				"head_position":{"x":270,"y":1030},
			},
			{
				"move":"U",
				"tail_position":{"x":500,"y":770},
				"head_position":{"x":160,"y":670},
			},
		],
		"alg": [
			  {
				"cardName": "PYRAMINX_01",
				"imagePath": "res://assets/images/pyraminx/1.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "PYRAMINX_02",
				"imagePath": "res://assets/images/pyraminx/1.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "PYRAMINX_03",
				"imagePath": "res://assets/images/pyraminx/1.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "PYRAMINX_04",
				"imagePath": "res://assets/images/pyraminx/1.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "PYRAMINX_05",
				"imagePath": "res://assets/images/pyraminx/1.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "PYRAMINX_06",
				"imagePath": "res://assets/images/pyraminx/1.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "PYRAMINX_07",
				"imagePath": "res://assets/images/pyraminx/1.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "PYRAMINX_08",
				"imagePath": "res://assets/images/pyraminx/1.png",
				"algorithm": "U (R U' R')"
			  },
		]
	},
	{
		#promedio sin cartas : 5.78
		#promedio con todas las cartas 0.97
		"name": "CUBE2X2",
		"scrambled_image": "res://assets/images/cube2x2/1.png",
		"solved_image": "res://assets/images/cube2x2/5.png",
		"initial_tournament_moves_qty" : 12,
		"moves" : [
			{
				"move":"R",
				"tail_position":{"x":300,"y":1100},
				"head_position":{"x":300,"y":650},
			},
			{
				"move":"U",
				"tail_position":{"x":370,"y":750},
				"head_position":{"x":30,"y":650},
			},
			{
				"move":"F",
				"tail_position":{"x":470,"y":650},
				"head_position":{"x":470,"y":1130},
			},
			{
				"move":"L",
				"tail_position":{"x":130,"y":580},
				"head_position":{"x":130,"y":970},
			},
		],
	},	
	{
		#promedio sin cartas 20.83
		#promedio con todas las cartas 4.55 (esto es irreal)
		"name": "CUBE4X4",
		"scrambled_image": "res://assets/images/cube4x4/1.png",
		"solved_image": "res://assets/images/cube4x4/6.png",
		"initial_tournament_moves_qty" : 40,
		"moves" : [
			{
				"move":"R",
				"tail_position":{"x":340,"y":1100},
				"head_position":{"x":340,"y":650},
			},
			{
				"move":"Rw",
				"tail_position":{"x":270,"y":1050},
				"head_position":{"x":270,"y":600},
			},
			{
				"move":"r",
				"tail_position":{"x":270,"y":1050},
				"head_position":{"x":270,"y":600},
			},
			{
				"move":"U",
				"tail_position":{"x":370,"y":730},
				"head_position":{"x":30,"y":600},
			},
			{
				"move":"Uw",
				"tail_position":{"x":370,"y":820},
				"head_position":{"x":50,"y":690},
			},
			{
				"move":"L",
				"tail_position":{"x":80,"y":580},
				"head_position":{"x":80,"y":970},
			},
			{
				"move":"Lw",
				"tail_position":{"x":180,"y":590},
				"head_position":{"x":210,"y":980},
			},
			{
				"move":"F",
				"tail_position":{"x":420,"y":650},
				"head_position":{"x":420,"y":1130},
			},
			{
				"move":"D",
				"tail_position":{"x":370,"y":1100},
				"head_position":{"x":50,"y":900},
			},
			{
				"move":"B",
				"tail_position":{"x":620,"y":1000},
				"head_position":{"x":650,"y":550},
			},
		],
		"alg": [
			  {
				"cardName": "CUBE4X4_01",
				"imagePath": "res://assets/images/cubes/cube4x4scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "CUBE4X4_02",
				"imagePath": "res://assets/images/cubes/cube4x4scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "CUBE4X4_03",
				"imagePath": "res://assets/images/cubes/cube4x4scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "CUBE4X4_04",
				"imagePath": "res://assets/images/cubes/cube4x4scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "CUBE4X4_05",
				"imagePath": "res://assets/images/cubes/cube4x4scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "CUBE4X4_06",
				"imagePath": "res://assets/images/cubes/cube4x4scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "CUBE4X4_07",
				"imagePath": "res://assets/images/cubes/cube4x4scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "CUBE4X4_08",
				"imagePath": "res://assets/images/cubes/cube4x4scrambled.png",
				"algorithm": "U (R U' R')"
			  },
		]
	},
	{
		"name": "SKEWB",
		"scrambled_image": "res://assets/images/cubes/skewbscrambled.png",
		"solved_image": "res://assets/images/cubes/skewbsolved.png",
		"initial_tournament_moves_qty" : 12,
		"moves" : [
			{
				"move":"R",
				"tail_position":{"x":2,"y":25},
				"head_position":{"x":2,"y":25},
			},
			{
				"move":"U",
				"tail_position":{"x":2,"y":25},
				"head_position":{"x":2,"y":25},
			},
			{
				"move":"L",
				"tail_position":{"x":2,"y":25},
				"head_position":{"x":2,"y":25},
			},
		],
		"alg": [
			  {
				"cardName": "SKEWB_01",
				"imagePath": "res://assets/images/cubes/skewbscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "SKEWB_02",
				"imagePath": "res://assets/images/cubes/skewbscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "SKEWB_03",
				"imagePath": "res://assets/images/cubes/skewbscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "SKEWB_04",
				"imagePath": "res://assets/images/cubes/skewbscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "SKEWB_05",
				"imagePath": "res://assets/images/cubes/skewbscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "SKEWB_06",
				"imagePath": "res://assets/images/cubes/skewbscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "SKEWB_07",
				"imagePath": "res://assets/images/cubes/skewbscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "SKEWB_08",
				"imagePath": "res://assets/images/cubes/skewbscrambled.png",
				"algorithm": "U (R U' R')"
			  },
		]
	},
	{
		"name": "SQUARE-1",
		"scrambled_image": "res://assets/images/cubes/square-1scrambled.png",
		"solved_image": "res://assets/images/cubes/square-1solved.png",
		"alg": [
			  {
				"cardName": "SQUARE1_01",
				"imagePath": "res://assets/images/cubes/square-1scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "SQUARE1_02",
				"imagePath": "res://assets/images/cubes/square-1scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "SQUARE1_03",
				"imagePath": "res://assets/images/cubes/square-1scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "SQUARE1_04",
				"imagePath": "res://assets/images/cubes/square-1scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "SQUARE1_05",
				"imagePath": "res://assets/images/cubes/square-1scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "SQUARE1_06",
				"imagePath": "res://assets/images/cubes/square-1scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "SQUARE1_07",
				"imagePath": "res://assets/images/cubes/square-1scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "SQUARE1_08",
				"imagePath": "res://assets/images/cubes/square-1scrambled.png",
				"algorithm": "U (R U' R')"
			  },
		]
	},
	{
		"name": "AXIS",
		"scrambled_image": "res://assets/images/cubes/axis3x3scrambled.png",
		"solved_image": "res://assets/images/cubes/axis3x3solved.png",
		"alg": [
			  {
				"cardName": "AXIS_01",
				"imagePath": "res://assets/images/cubes/axis3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "AXIS_02",
				"imagePath": "res://assets/images/cubes/axis3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "AXIS_03",
				"imagePath": "res://assets/images/cubes/axis3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "AXIS_04",
				"imagePath": "res://assets/images/cubes/axis3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "AXIS_05",
				"imagePath": "res://assets/images/cubes/axis3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "AXIS_06",
				"imagePath": "res://assets/images/cubes/axis3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "AXIS_07",
				"imagePath": "res://assets/images/cubes/axis3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "AXIS_08",
				"imagePath": "res://assets/images/cubes/axis3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
		]
	},
	{
		"name": "MASTERMORPHIX",
		"scrambled_image":  "res://assets/images/cubes/mastermorphix3x3scrambled.png",
		"solved_image": "res://assets/images/cubes/mastermorphix3x3solved.png",
		"alg": [
			  {
				"cardName": "MASTERMORPHIX3X3_01",
				"imagePath": "res://assets/images/cubes/mastermorphix3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MASTERMORPHIX3X3_02",
				"imagePath": "res://assets/images/cubes/mastermorphix3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MASTERMORPHIX3X3_03",
				"imagePath": "res://assets/images/cubes/mastermorphix3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MASTERMORPHIX3X3_04",
				"imagePath": "res://assets/images/cubes/mastermorphix3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MASTERMORPHIX3X3_05",
				"imagePath": "res://assets/images/cubes/mastermorphix3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MASTERMORPHIX3X3_06",
				"imagePath": "res://assets/images/cubes/mastermorphix3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MASTERMORPHIX3X3_07",
				"imagePath": "res://assets/images/cubes/mastermorphix3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MASTERMORPHIX3X3_08",
				"imagePath": "res://assets/images/cubes/mastermorphix3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
		]
	},
	{
		"name": "DINO",
		"scrambled_image":  "res://assets/images/cubes/dinoscrambled.png",
		"solved_image": "res://assets/images/cubes/dinosolved.png",
		"alg": [
			  {
				"cardName": "DINO_01",
				"imagePath": "res://assets/images/cubes/dinoscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "DINO_02",
				"imagePath": "res://assets/images/cubes/dinoscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "DINO_03",
				"imagePath": "res://assets/images/cubes/dinoscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "DINO_04",
				"imagePath": "res://assets/images/cubes/dinoscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "DINO_05",
				"imagePath": "res://assets/images/cubes/dinoscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "DINO_06",
				"imagePath": "res://assets/images/cubes/dinoscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "DINO_07",
				"imagePath": "res://assets/images/cubes/dinoscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "DINO_08",
				"imagePath": "res://assets/images/cubes/dinoscrambled.png",
				"algorithm": "U (R U' R')"
			  },
		]
	},
	{
		"name": "CUBE5X5",
		"scrambled_image": "res://assets/images/cubes/cube5x5scrambled.png",
		"solved_image": "res://assets/images/cubes/cube5x5solved.png",
		"alg": [
			  {
				"cardName": "CUBE5X5_01",
				"imagePath": "res://assets/images/cubes/cube5x5scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "CUBE5X5_02",
				"imagePath": "res://assets/images/cubes/cube5x5scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "CUBE5X5_03",
				"imagePath": "res://assets/images/cubes/cube5x5scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "CUBE5X5_04",
				"imagePath": "res://assets/images/cubes/cube5x5scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "CUBE5X5_05",
				"imagePath": "res://assets/images/cubes/cube5x5scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "CUBE5X5_06",
				"imagePath": "res://assets/images/cubes/cube5x5scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "CUBE5X5_07",
				"imagePath": "res://assets/images/cubes/cube5x5scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "CUBE5X5_08",
				"imagePath": "res://assets/images/cubes/cube5x5scrambled.png",
				"algorithm": "U (R U' R')"
			  },
		]
	},
	{
		"name": "GHOST3X3",
		"scrambled_image": "res://assets/images/cubes/ghost3x3scrambled.png",
		"solved_image": "res://assets/images/cubes/ghost3x3solved.png",
		"alg": [
			  {
				"cardName": "GHOST_01",
				"imagePath": "res://assets/images/cubes/ghost3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "GHOST_02",
				"imagePath": "res://assets/images/cubes/ghost3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "GHOST_03",
				"imagePath": "res://assets/images/cubes/ghost3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "GHOST_04",
				"imagePath": "res://assets/images/cubes/ghost3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "GHOST_05",
				"imagePath": "res://assets/images/cubes/ghost3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "GHOST_06",
				"imagePath": "res://assets/images/cubes/ghost3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "GHOST_07",
				"imagePath": "res://assets/images/cubes/ghost3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "GHOST_08",
				"imagePath": "res://assets/images/cubes/ghost3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
		]
	},
	{
		"name": "MIRROR",
		"scrambled_image": "res://assets/images/cubes/mirror3x3scrambled.png",
		"solved_image":  "res://assets/images/cubes/mirror3x3solved.png",
		"alg": [
			  {
				"cardName": "MIRROR3X3_01",
				"imagePath": "res://assets/images/cubes/mirror3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MIRROR3X3_02",
				"imagePath": "res://assets/images/cubes/mirror3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MIRROR3X3_03",
				"imagePath": "res://assets/images/cubes/mirror3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MIRROR3X3_04",
				"imagePath": "res://assets/images/cubes/mirror3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MIRROR3X3_05",
				"imagePath": "res://assets/images/cubes/mirror3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MIRROR3X3_06",
				"imagePath": "res://assets/images/cubes/mirror3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MIRROR3X3_07",
				"imagePath": "res://assets/images/cubes/mirror3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MIRROR3X3_08",
				"imagePath": "res://assets/images/cubes/mirror3x3scrambled.png",
				"algorithm": "U (R U' R')"
			  },
		]
	},	
	{
		"name": "MIRROR PYRAMINX",
		"scrambled_image": "res://assets/images/cubes/mirrorpyraminxscrambled.png",
		"solved_image":  "res://assets/images/cubes/mirrorpyraminxsolved.png",
		"alg": [
				{
				"cardName": "MIRRORPYRAMINX_01",
				"imagePath": "res://assets/images/cubes/mirrorpyraminxscrambled.png",
				"algorithm": "U (R U' R')"
				},
				{
				"cardName": "MIRRORPYRAMINX_02",
				"imagePath": "res://assets/images/cubes/mirrorpyraminxscrambled.png",
				"algorithm": "U (R U' R')"
				},
				{
				"cardName": "MIRRORPYRAMINX_03",
				"imagePath": "res://assets/images/cubes/mirrorpyraminxscrambled.png",
				"algorithm": "U (R U' R')"
				},
				{
				"cardName": "MIRRORPYRAMINX_04",
				"imagePath": "res://assets/images/cubes/mirrorpyraminxscrambled.png",
				"algorithm": "U (R U' R')"
				},
				{
				"cardName": "MIRRORPYRAMINX_05",
				"imagePath": "res://assets/images/cubes/mirrorpyraminxscrambled.png",
				"algorithm": "U (R U' R')"
				},
				{
				"cardName": "MIRRORPYRAMINX_06",
				"imagePath": "res://assets/images/cubes/mirrorpyraminxscrambled.png",
				"algorithm": "U (R U' R')"
				},				
				{
				"cardName": "MIRRORPYRAMINX_07",
				"imagePath": "res://assets/images/cubes/mirrorpyraminxscrambled.png",
				"algorithm": "U (R U' R')"
				},
				{
				"cardName": "MIRRORPYRAMINX_08",
				"imagePath": "res://assets/images/cubes/mirrorpyraminxscrambled.png",
				"algorithm": "U (R U' R')"
				},				
		]
	},	
	{
		"name": "2X2X3",
		"scrambled_image": "res://assets/images/cubes/2x2x3scrambled.png",
		"solved_image":  "res://assets/images/cubes/2x2x3solved.png",
		"alg": [
				{
				"cardName": "2X2X3_01",
				"imagePath": "res://assets/images/cubes/2x2x3scrambled.png",
				"algorithm": "U (R U' R')"
				},
				{
				"cardName": "2X2X3_02",
				"imagePath": "res://assets/images/cubes/2x2x3scrambled.png",
				"algorithm": "U (R U' R')"
				},
				{
				"cardName": "2X2X3_03",
				"imagePath": "res://assets/images/cubes/2x2x3scrambled.png",
				"algorithm": "U (R U' R')"
				},
				{
				"cardName": "2X2X3_04",
				"imagePath": "res://assets/images/cubes/2x2x3scrambled.png",
				"algorithm": "U (R U' R')"
				},
				{
				"cardName": "2X2X3_05",
				"imagePath": "res://assets/images/cubes/2x2x3scrambled.png",
				"algorithm": "U (R U' R')"
				},
				{
				"cardName": "2X2X3_06",
				"imagePath": "res://assets/images/cubes/2x2x3scrambled.png",
				"algorithm": "U (R U' R')"
				},
				{
				"cardName": "2X2X3_07",
				"imagePath": "res://assets/images/cubes/2x2x3scrambled.png",
				"algorithm": "U (R U' R')"
				},
				{
				"cardName": "2X2X3_08",
				"imagePath": "res://assets/images/cubes/2x2x3scrambled.png",
				"algorithm": "U (R U' R')"
				},
		]
	},	
	{
		"name": "MEGAMINX",
		"scrambled_image": "res://assets/images/cubes/megaminxscrambled.png",
		"solved_image": "res://assets/images/cubes/megaminxsolved.png",
		"alg": [
			  {
				"cardName": "MEGAMINX_01",
				"imagePath": "res://assets/images/cubes/megaminxscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MEGAMINX_02",
				"imagePath": "res://assets/images/cubes/megaminxscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MEGAMINX_03",
				"imagePath": "res://assets/images/cubes/megaminxscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MEGAMINX_04",
				"imagePath": "res://assets/images/cubes/megaminxscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MEGAMINX_05",
				"imagePath": "res://assets/images/cubes/megaminxscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MEGAMINX_06",
				"imagePath": "res://assets/images/cubes/megaminxscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MEGAMINX_07",
				"imagePath": "res://assets/images/cubes/megaminxscrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "MEGAMINX_08",
				"imagePath": "res://assets/images/cubes/megaminxscrambled.png",
				"algorithm": "U (R U' R')"
			  },
		]
	},
	{
		"name": "TIMEMACHINE3X3", 
		"scrambled_image": "res://assets/images/cubes/timemachinescrambled.png",
		"solved_image": "res://assets/images/cubes/timemachinesolved.png",
		"alg": [
			  {
				"cardName": "TIMEMACHINE_01",
				"imagePath": "res://assets/images/cubes/timemachinescrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "TIMEMACHINE_02",
				"imagePath": "res://assets/images/cubes/timemachinescrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "TIMEMACHINE_03",
				"imagePath": "res://assets/images/cubes/timemachinescrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "TIMEMACHINE_04",
				"imagePath": "res://assets/images/cubes/timemachinescrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "TIMEMACHINE_05",
				"imagePath": "res://assets/images/cubes/timemachinescrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "TIMEMACHINE_06",
				"imagePath": "res://assets/images/cubes/timemachinescrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "TIMEMACHINE_07",
				"imagePath": "res://assets/images/cubes/timemachinescrambled.png",
				"algorithm": "U (R U' R')"
			  },
			  {
				"cardName": "TIMEMACHINE_08",
				"imagePath": "res://assets/images/cubes/timemachinescrambled.png",
				"algorithm": "U (R U' R')"
			  },	
		]
	},
]

var characters = {
  "Phantom Solve": {
	"CUBE3X3": { "min": 6.90, "max": 7.90 },
	"CUBE2X2": { "min": 2.80, "max": 3.30 },
	"PYRAMINX": { "min": 3.20, "max": 3.90 },
	"CUBE4X4": { "min": 26.00, "max": 29.00 }
  },
  "Phoenix Twist": {
	"CUBE3X3": { "min": 9.80, "max": 11.00 },
	"CUBE2X2": { "min": 3.10, "max": 3.90 },
	"PYRAMINX": { "min": 3.60, "max": 4.60 },
	"CUBE4X4": { "min": 35.00, "max": 40.00 }
  },
  "Mecha Scramble": {
	"CUBE3X3": { "min": 15.40, "max": 16.70 },
	"CUBE2X2": { "min": 4.20, "max": 5.10 },
	"PYRAMINX": { "min": 4.90, "max": 6.00 },
	"CUBE4X4": { "min": 50.00, "max": 56.00 }
  },
  "Aqua Shift": {
	"CUBE3X3": { "min": 17.20, "max": 18.60 },
	"CUBE2X2": { "min": 5.00, "max": 5.80 },
	"PYRAMINX": { "min": 6.00, "max": 7.50 },
	"CUBE4X4": { "min": 56.00, "max": 65.00 }
  },
  "Neon Blaze": {
	"CUBE3X3": { "min": 8.70, "max": 9.60 },
	"CUBE2X2": { "min": 2.80, "max": 3.20 },
	"PYRAMINX": { "min": 3.60, "max": 4.30 },
	"CUBE4X4": { "min": 30.00, "max": 35.00 }
  },
  "Nixy": {
	"CUBE3X3": { "min": 9.40, "max": 10.40 },
	"CUBE2X2": { "min": 3.00, "max": 3.60 },
	"PYRAMINX": { "min": 3.80, "max": 4.40 },
	"CUBE4X4": { "min": 34.00, "max": 39.00 }
  }
}


var players = [
	{"name": "👻 Phantom Solve", },
	{"name": "🦇 Dracube",},
	{"name": "🔥 Phoenix Twist", },
	{"name": "🤖 Mecha Scramble",},  
	{"name": "🌊 Aqua Shift", },
]
