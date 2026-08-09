behaviour("SpareAmmoOnEmpty")

-- Keys:
--   (none - reads weapon.maxAmmo directly to compute the borrowed bonus)

function SpareAmmoOnEmpty:Start()
    self.weapon = self.gameObject.GetComponent(Weapon)

    self.baseMaxSpareAmmo = self.weapon.maxSpareAmmo
    self.lastAmmo = nil
end

function SpareAmmoOnEmpty:Update()
    if self.weapon == nil then return end

    if self.weapon.ammo ~= self.lastAmmo then
        self.lastAmmo = self.weapon.ammo

        if self.weapon.ammo <= 0 then
            self.weapon.maxSpareAmmo = self.baseMaxSpareAmmo + self.weapon.maxAmmo
        else
            self.weapon.maxSpareAmmo = self.baseMaxSpareAmmo
        end
    end
end