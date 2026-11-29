# SpareAmmoOnEmpty.lua
This script lets an empty weapon hold one extra magazine of spare ammo. Resupplying a weapon with an empty magazine then gives a full magazine plus full spare ammo after the reload, instead of one magazine less.

## Step 1: Component Setup
1. Select the main (root) game object of your weapon in Unity
2. Add a `Scripted Behaviour` component to it
3. Set the Source of the Scripted Behaviour to your script file. The file must be named exactly `SpareAmmoOnEmpty.lua`
4. Enable `Keep Scripts On Third Person` in the `Weapon` script
5. Set `Ammo` and `Spare Ammo` in the `Weapon` script to 0 or more. The script leaves a weapon alone if it has an unlimited magazine (`Ammo` -1), no resupply (`Spare Ammo` -1) or infinite spare ammo (`Spare Ammo` -2)

This script has no Data Container keys and needs no Animator setup.
