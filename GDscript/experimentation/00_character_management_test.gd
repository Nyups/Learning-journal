# [This is an exercise]
# Requierment to pass:
#-------------------------------------------------------------------------------------------------------------
# Create a player                       [x]
# Create a monster                      [x]
# Create an inventory                   [x]
# Create a damage system                []
# Create a game over                    []
# Display health in terminal            []
# Display inventory in terminal         []
#-------------------------------------------------------------------------------------------------------------

# PLayer zone
var player = {
    "name": "Mimo",
    "level" : 5,
    # Stats Zone ------------------------
    "stats" : {
        "health": 20,
        "attack": 2,
        "mind" : 6,
        "defense": 5
    },
    # Skill Zone ------------------------
    "skill" : {
        "punch" : {"potency": 3, "type": "close combat"},
        "hack" : {"potency": 3, "type": "special"}
    },
    "inventory": ["energy drink", "laptop", "noodle"]
}

# Monsters zone
var monsters = [
    {
        "name": "Slime",
        "level": 2,
        # Stats Zone ------------------------
        "stats": {
            "health": 7,
            "attack": 2,
            "mind": 1,
            "defense": 3
        },
        # Skill Zone ------------------------
        "skill" : {
            "squish": {"potency": 1, "type": "close combat"},
            "spray": {"potency": 2, "type": "special"}
        }
    },
    {
        "name": "goblin",
        "level": 2,
        # Stats Zone ------------------------
        "stats": {
            "health": 10,
            "attack": 4,
            "mind": 1,
            "defense": 5
        },
        # Skill Zone ------------------------
        "skill" : {
            "stab": {"potency": 4, "type": "close combat"},
            "bite": {"potency": 2, "type": "special"}
        }
    },
    {
        "name": "troll",
        "level": 5,
        # Stats Zone ------------------------
        "stats": {
            "health": 20,
            "attack": 7,
            "mind": 1,
            "defense": 7
        },
        # Skill Zone ------------------------
        "skill" : {
            "smash": {"potency": 7, "type": "close combat"},
            "roar": {"potency": 5, "type": "special"}
        }
    }
]

func _ready -> void:
    prints("Player :",player["name"])
    prints("Inventory :",player["inventory"])

