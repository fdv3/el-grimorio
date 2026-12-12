class_name GameConstants
extends RefCounted

const ACTION_EXAMINE: String = "examine"
const ACTION_USE: String = "use"
const ACTION_TAKE: String = "take"
const ACTION_OPEN: String = "open"
const ACTION_CLOSE: String = "close"
const ACTION_GIVE: String = "give"
const ACTION_PUSH: String = "push"
const ACTION_PULL: String = "pull"
const ACTION_TALK_TO: String = "talk_to"
const ACTION_GO_TO: String = "go_to"
const ACTION_NAMES: Dictionary[String, String] = {
  ACTION_EXAMINE: "Examine",
  ACTION_USE: "Use",
  ACTION_TAKE: "Take",
  ACTION_OPEN: "Open",
  ACTION_CLOSE: "Close",
  ACTION_GIVE: "Give",
  ACTION_PUSH: "Push",
  ACTION_PULL: "Pull",
  ACTION_TALK_TO: "Talk to",
  ACTION_GO_TO: "Go to"
}
const MAX_HUMANITY: int = 100
## Tags that mark names in messages, so the message bar can color them by kind.
const NAME_TAG_OBJECT: String = "object"
const NAME_TAG_ITEM: String = "item"
const NAME_TAG_SPELL: String = "spell"
const EFFECT_OPEN_LOCKS: String = "open_locks"
const EFFECT_TELEKINESIS: String = "telekinesis"
const EFFECT_ABSORB_ESSENCE: String = "absorb_essence"
const EFFECT_DISPEL_MAGIC: String = "dispel_magic"
## Tag that marks the result of an action, so the message bar can color it apart from the context line.
const MESSAGE_TAG_RESULT: String = "result"
const FACT_BOTTLE_RESTORES_ESSENCE: String = "bottle_restores_essence"
const FACT_DISPEL_MAGIC_SCROLL_READ: String = "dispel_magic_scroll_read"
## Every fact the player can find out. Character warns about any fact not listed here.
const FACTS: Array[String] = [
  FACT_BOTTLE_RESTORES_ESSENCE,
  FACT_DISPEL_MAGIC_SCROLL_READ
]
## Group of the nodes that react to the player's corruption level. They have a corruption_level property, set when the player's humanity changes.
const GROUP_CORRUPTION: String = "corruption"
