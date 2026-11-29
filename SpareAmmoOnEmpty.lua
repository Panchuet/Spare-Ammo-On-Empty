behaviour("SpareAmmoOnEmpty")

-- Keys:
--   none (reads weapon.maxAmmo directly to compute the borrowed bonus)

function SpareAmmoOnEmpty:Start()
    local weapon = self.gameObject.GetComponent(Weapon)
    if not weapon or weapon.maxAmmo < 0 or weapon.maxSpareAmmo < 0 then return end

    self.weapon = weapon
    self.baseMaxSpareAmmo = weapon.maxSpareAmmo
    self.lastAmmo = nil
end

function SpareAmmoOnEmpty:Update()
    if not self.weapon then return end

    if self.weapon.ammo ~= self.lastAmmo then
        self.lastAmmo = self.weapon.ammo

        if self.weapon.ammo <= 0 then
            self.weapon.maxSpareAmmo = self.baseMaxSpareAmmo + self.weapon.maxAmmo
        else
            self.weapon.maxSpareAmmo = self.baseMaxSpareAmmo
        end
    end
end
