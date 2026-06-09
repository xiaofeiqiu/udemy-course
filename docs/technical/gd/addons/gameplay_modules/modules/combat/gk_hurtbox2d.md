# gk_hurtbox2d.gd

## Contract

| Field | Value |
| --- | --- |
| Godot path | `res://addons/gameplay_modules/modules/combat/gk_hurtbox2d.gd` |
| Class name | GKHurtbox2D |
| Extends | `Area2D` |
| Extends contract | Godot built-in. |
| Introduced in | Player attack chapter. |
| Implementation status | target contract. |

## Responsibility

Convert Area2D hits into actor-targeted effect receiving behavior.

## Does Not Own

applying damage math, choosing attack timing, or emitting UI feedback.

## Exported Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `actor_path` | `NodePath` | Owning actor path. |
| `accepted_teams` | `PackedStringArray` | Teams allowed to affect this hurtbox. |
| `reject_same_actor` | `bool` | Rejects effects from the owning actor when true. |

## Public Fields

| Field | Type | Purpose |
| --- | --- | --- |
| `actor` | `GKActor` | Cached owner resolved from `actor_path` or nearest parent actor. |

## Runtime Public State

None.

## Public Signals

None in the first contract.

## Public Functions

| Function | Input | Output | Purpose |
| --- | --- | --- | --- |
| `can_receive_from(source)` | `Node` | `bool` | Checks team/source rules. |
| `receive_effects(effects, context)` | `Array`, `GKEffectContext` | `Array` | Applies incoming effects. |
| `get_actor()` | none | `GKActor` or `null` | Returns the actor that should become `context.target`. |
| `retarget_context(context)` | `GKEffectContext` | `GKEffectContext` | Returns a context with target set to this hurtbox's actor. |

## Inputs

source actor, effects, and context.

## Outputs

effect result list.

## Side Effects

resolves owning actor and may change owning actor state through effects.

## Code Example

```gdscript
if hurtbox.can_receive_from(attacker):
    hurtbox.receive_effects(hitbox.effects, hurtbox.retarget_context(context))
```

## Validation

friendly/team filtering works before effects are applied.

Damage effects should see the owning `GKActor` or its health component as the target, not the raw Area2D node.

## Common Mistakes

Do not put enemy AI or UI feedback here.
