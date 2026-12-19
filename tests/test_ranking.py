"""Pruebas rápidas sin red: python3 -m unittest tests.test_ranking"""
import unittest
from ranking import pobcode, prices, aggregate

XML = """<PathOfBuilding2><Build level="90" className="Witch" ascendClassName="Lich"/>
<Items activeItemSet="1">
<Item id="1">
Rarity: UNIQUE
Atziri's Disdain
Gold Circlet
</Item>
<Item id="2">
Rarity: RARE
Doom Coil
Gold Ring
</Item>
<Item id="3">
Rarity: UNIQUE
Kaom's Heart
Glorious Plate
</Item>
<ItemSet id="1"><Slot name="Helmet" itemId="1"/><Slot name="Ring 1" itemId="2"/>
<Slot name="Body Armour" itemId="3"/><Slot name="Gloves" itemId="0"/></ItemSet>
</Items></PathOfBuilding2>"""


class T(unittest.TestCase):
    def test_roundtrip(self):
        self.assertEqual(pobcode.decode(pobcode.encode(XML)), XML)
        self.assertEqual(pobcode.to_xml(pobcode.encode(XML)), XML)

    def test_attrs(self):
        a = pobcode.build_attrs(XML)
        self.assertEqual((a["className"], a["ascendClassName"], a["level"]), ("Witch", "Lich", "90"))

    def test_ninja_rejected(self):
        with self.assertRaises(ValueError):
            pobcode.to_xml("https://poe.ninja/poe2/pob/abc123")

    def test_price(self):
        p = prices.price_build(XML, {"unit": "divine", "uniques": {"Atziri's Disdain": 3.5}})
        self.assertEqual(p["price"], 3.5)
        self.assertEqual(p["unpricedUniques"], ["Kaom's Heart"])
        self.assertEqual(p["unpricedRares"], 1)

    def test_pct(self):
        self.assertEqual(aggregate.pct([1, 2, 3, 4], 0.75), 3.25)


if __name__ == "__main__":
    unittest.main()
