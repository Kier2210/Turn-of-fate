extends Node

@export var menu: Array[String] = ["Burger", "Frytki", "Cola", "Pizza", "Sałatka", "Lody"]

# Odniesienie do węzła Label na scenie
@onready var tekst_zamowienia: Label = $Label

func _ready() -> void:
	var nowe_zamowienie: Array[String] = generuj_zamowienie(1)
	
	# Łączymy listę produktów w jeden napis oddzielony przecinkami i wyświetlamy na ekranie
	tekst_zamowienia.text = "Order: " + ", ".join(nowe_zamowienie)

func generuj_zamowienie(min_sztuk: int = 1, max_sztuk: int = 1) -> Array[String]:
	var zamowienie: Array[String] = []
	if menu.is_empty():
		return zamowienie
		
	var ilosc: int = randi_range(min_sztuk, max_sztuk)
	for i in range(ilosc):
		zamowienie.append(menu.pick_random())
		
	return zamowienie
