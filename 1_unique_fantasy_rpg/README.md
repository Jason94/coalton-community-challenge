# December 2026 - January 2027: Unique Fantasy RPG

The challenge is to create Unique Fantasy RPG, a text-based RPG game.

This file lays out the basic requirements for the game. It does not describe exactly how the text menus, descriptions, etc. should be presented to the player.

## Using the Project Template

This directory contains a small project template to get you started. To start, clone this repository into a Common Lisp workspace folder. By default, that's `~/quicklisp/local-projects` or `~/.roswell/local-projects` if using Roswell.

Then, you can load the project by opening a REPL and running:

```lisp
(asdf:load-system "Unique Fantasy RPG")
```

and run the main function with:

```lisp
(unique-fantasy-rpg:main)
```

## Character Creation

When the game starts, the user is prompted to create a character with the following information:

Name
Class (Fighter or Rogue)
Attributes: Each rolled randomly, 1d6:
- Strength
- Dexterity
- Constitution

HP: The Constitution attribute + Class Hit Die (randomly rolled)
- Fighter: 1d10
- Rogue: 1d6

Starting Item: (See "Items" below)
- Fighter: Starts with a Sword
- Rogue: Starts with a Dagger and a Potion of Minor Enhancement.

Starting Gold:
- Fighter: 2gp
- Rogue: 8gp

## Items

The program should load all of the item data from the `data/items.txt` file.

Items can be of two types: weapons or consumables. See the data file for more details. Consumables are removed from the player's inventory when used, and can only be used during a fight.

Items can be equipped at town. The player's starting weapon starts equipped. A player can never have no weapon equipped.

## Status Conditions:

The following status conditions can be applied to either the player or an enemy by various effects in the game:

- Bleed: At the start of each turn, the recipient loses 2hp. 10% chance of wearing off after each HP loss.
- Sluggish: Recipient loses Strength bonus to damage. Wears off after the end of the third round that the affected character is sluggish during their turn.
- Enhanced: Add your Dexterity to damage. Wears off at the end of the fight, or as specified by the applying effect.

Status conditions are cleared after every fight.

Characters can receive multiple statuses. If a character receives a status that they already have, if that status is one that has a deterministic end (Sluggish and sometimes Enhanced above), then the "new" status replaces the "old" status only if it would last longer. Otherwise, the "new" status has no effect.

## Town:

The player starts in town. At town, the player can choose to go shopping or go adventuring. When the player goes to town, they heal back to their maximum HP.

The player can also choose to equip a weapon from their inventory, which they will use when they go adventuring.

The player can also choose to retire. When they retire, the game prints a message showing how many of each kind of enemies they have defeated, then exits the game.

## Shopping:

The shop stocks two random consumable items, and one random weapon. The shop is restocked every three adventures, and unsold items are replaced. When the player buys an item, it does not get replaced until the restock.

## Adventuring:

When the player goes adventuring, they fight a random enemy. If they die, the game is over. If they beat the enemy, they go back to town.

Enemies are stored in the `data/enemies.txt` file.

When the player defeats an enemy, they gain any loot described in the enemy's datasheet. Some drops might be randomly determined by a die equation. If any gold is dropped, rogues gain 1.25x that amount, rounded up to the nearest 1gp.

## Fighting:

Fights are 1-1 between the player and an enemy. Each round, the combatant with the higher dexterity goes first. If their dexterities are tied, then a random combatant goes first.

Each round, a combatant can use a consumable or attack. If they use a consumable, they can pick from any in their inventory.

If they attack, they roll a d20 and add the attack bonus of the weapon. If it is greater than or equal to (10 + Target Dexterity) then they hit. A hit does (damage of the weapon + Strength) to the target's HP. If either combatant's HP falls to 0 or below, they lose. (See `Adventuring` for player death.)

Enemies always act. Most enemies can only attack. Some enemies have a special action, which they have a chance of using.

An attack always deals at least 1 damage if it hits.

## Optional Challenges

If you implement all of the features above, implement these optional challenges:

### Leveling Up

Enemies datasheets have an "XP Award." This XP award is not used in the basic challenge. To implement leveling up, the player should get the XP award from an enemy when they win a fight. The player starts with 0xp and is level 1. To level up, they need to earn (5 * current level) XP or more. When they level, all XP is lost. The player levels up when they go back to town.

At every odd level, the player can choose to increase an attribute by 1, to a maximum of 8. If the player increases Constitution, they gain (level/2) rounded up to their maximum HP immediately. In addition, that extra Constitution point is counted when they gain HP for this level up.

When a player levels up, they gain (X + 1dConstitution) maximum HP, where X is:
- Fighter: 3
- Rogue: 1

### Priest Class

Add a Priest class to the game. 

The priest has a 1d8 hit die, gains (2 + 1dConstitution on level) maximum HP on level up, starts with a Mace, and starts with 0gp. The priest can "Pray" as their action in a combat round, where their god restores 25%-50% of their maximum HP at random. (Even distribution, inclusive, rounded down and rounded up on both ends, respectively.)

After being healed, a priest has a 5% chance of losing their god's favor when they pray. They cannot pray until they regain their god's favor. To regain the favor, they must make a donation of 5gp, which they can do in town. This is a new action only available to priests in the town.

Priests begin the game with their god's favor.
