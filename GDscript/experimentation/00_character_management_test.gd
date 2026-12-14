# [This is an exercise]
# Requierment to pass:
#-------------------------------------------------------------------------------------------------------------
# Create a player                       [x]
# Create a monster                      [x]
# Create an inventory                   [x]
# Create a damage system                [x] kinda
# Create a game over                    [x]
# Display health in terminal            [x]
# Display inventory in terminal         [x]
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
    "skills" : {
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
        "skills" : {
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
        "skills" : {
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
        "skills" : {
            "smash": {"potency": 7, "type": "close combat"},
            "roar": {"potency": 5, "type": "special"}
        }
    }
]

func attack(potency,defense):
    return potency - defense


# Attack Zone ------------------------

func _ready():
    prints("Player :",player["name"])
    prints("Inventory :",player["inventory"])
    prints("Health:", player["stats"]["health"])
    return player["stats"]["health"] -= attack(monsters[0]["skills"]["squish"]["potency"],player["stats"]["defense"])

    if player["stats"]["health"] < 1:
        prints("Player", player["name"], "died...")


# ------------------------ Corrected version ------------------------


# Player zone
var player = {
    "name": "Mimo",
    "level": 5,
    "stats": {
        "health": 20,
        "attack": 2,
        "mind": 6,
        "defense": 5
    },
    "skill": {
        "punch": {"potency": 3, "type": "close combat"},
        "hack": {"potency": 3, "type": "special"}
    },
    "inventory": ["energy drink", "laptop", "noodle"]
}

# Monsters zone
var monsters = [
    {
        "name": "Slime",
        "level": 2,
        "stats": {
            "health": 7,
            "attack": 2,
            "mind": 1,
            "defense": 3
        },
        "skill": {
            "squish": {"potency": 1, "type": "close combat"},
            "spray": {"potency": 2, "type": "special"}
        }
    },
    {
        "name": "Goblin",
        "level": 2,
        "stats": {
            "health": 10,
            "attack": 4,
            "mind": 1,
            "defense": 5
        },
        "skill": {
            "stab": {"potency": 4, "type": "close combat"},
            "bite": {"potency": 2, "type": "special"}
        }
    },
    {
        "name": "Troll",
        "level": 5,
        "stats": {
            "health": 20,
            "attack": 7,
            "mind": 1,
            "defense": 7
        },
        "skill": {
            "smash": {"potency": 7, "type": "close combat"},
            "roar": {"potency": 5, "type": "special"}
        }
    }
]


# Damage calculation
func attack(potency: int, defense: int) -> int: # Case sensitive proofing
    return max(0, potency - defense)
    #-"max()" : Is a built-in GDScript global function. return the largest value amongst numbers provided  
    #-"0"     : Minimun possible damage.

    # "max()" example :
        #   print(max(5, 10))   # 10
        #   print(max(20, 3))   # 20
        #   print(max(-5, 0))   # 0


# Attack zone
func _ready():
    prints("Player:", player["name"])
    prints("Inventory:", player["inventory"])

    # Select monster
    var monster = monsters[2]

    prints("You encountered:", monster["name"])

    # Calculate damage
    var damage = attack(
        monster["skill"]["smash"]["potency"],
        player["stats"]["defense"]
    )

    # Apply damage
    player["stats"]["health"] -= damage

    prints("Damage received:", damage)
    prints("Remaining health:", player["stats"]["health"])

    # Game over check
    if player["stats"]["health"] < 1:
        prints("Player", player["name"], "died...")
    else:
        prints("Player", player["name"], "survived!")
