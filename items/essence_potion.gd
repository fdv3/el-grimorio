class_name EssencePotion
extends InventoryItem

## Essence gained when drunk; negative to lose it.
@export var essence_change: int = 0
## Fact the player must know to be allowed to drink it. Empty: it can be drunk at any time.
@export var required_fact: String = ""
## Text to be shown when the essence changes.
@export var drink_text_key: String = ""

func use_alone(player: PlayerCharacter) -> String:
  if not required_fact.is_empty() and not player.knows(required_fact):
    return super(player)
  player.essence += essence_change
  player.inventory.remove_item(id)
  var change_text: String = ""
  if essence_change >= 0:
    change_text = tr("You recover {amount} essence.").format({"amount": essence_change})
  else:
    change_text = tr("You lose {amount} essence.").format({"amount": -essence_change})
  if drink_text_key.is_empty():
    return change_text
  return tr(drink_text_key) + " " + change_text
