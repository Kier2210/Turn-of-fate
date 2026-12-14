extends Control

@onready var wynik: Label = $Wynik
@onready var sprawdz_button: Button = $SprawdzButton

var wybrane_grafiki: Array[int] = [-1, -1, -1, -1]

var poprawna_kombinacja: Array[int] = [1, 3, 0, 2]


func _ready() -> void:
	
	$Element1/Grafika1.pressed.connect(_wybrano_grafike.bind(0, 0))
	$Element1/Grafika2.pressed.connect(_wybrano_grafike.bind(0, 1))
	$Element1/Grafika3.pressed.connect(_wybrano_grafike.bind(0, 2))
	$Element1/Grafika4.pressed.connect(_wybrano_grafike.bind(0, 3))

	
	$Element2/Grafika1.pressed.connect(_wybrano_grafike.bind(1, 0))
	$Element2/Grafika2.pressed.connect(_wybrano_grafike.bind(1, 1))
	$Element2/Grafika3.pressed.connect(_wybrano_grafike.bind(1, 2))
	$Element2/Grafika4.pressed.connect(_wybrano_grafike.bind(1, 3))

	
	$Element3/Grafika1.pressed.connect(_wybrano_grafike.bind(2, 0))
	$Element3/Grafika2.pressed.connect(_wybrano_grafike.bind(2, 1))
	$Element3/Grafika3.pressed.connect(_wybrano_grafike.bind(2, 2))
	$Element3/Grafika4.pressed.connect(_wybrano_grafike.bind(2, 3))

	
	$Element4/Grafika1.pressed.connect(_wybrano_grafike.bind(3, 0))
	$Element4/Grafika2.pressed.connect(_wybrano_grafike.bind(3, 1))
	$Element4/Grafika3.pressed.connect(_wybrano_grafike.bind(3, 2))
	$Element4/Grafika4.pressed.connect(_wybrano_grafike.bind(3, 3))

	
	sprawdz_button.pressed.connect(_sprawdz_wybory)

	wynik.text = "Wybierz po jednej grafice z każdego elementu."


func _wybrano_grafike(numer_elementu: int, numer_grafiki: int) -> void:
	wybrane_grafiki[numer_elementu] = numer_grafiki

	wynik.text = "Wybrano grafikę %d dla elementu %d." % [
		numer_grafiki + 1,
		numer_elementu + 1
	]

	
	_pokaz_wybor(numer_elementu, numer_grafiki)


func _pokaz_wybor(numer_elementu: int, numer_grafiki: int) -> void:
	var nazwa_elementu := "Element%d" % (numer_elementu + 1)
	var element = get_node(nazwa_elementu)

	for i in range(4):
		var nazwa_grafiki := "Grafika%d" % (i + 1)
		var przycisk = element.get_node(nazwa_grafiki)

		# Reset wyglądu wszystkich grafik
		przycisk.modulate = Color.WHITE

	# Podświetlenie wybranej grafiki
	var wybrana_nazwa := "Grafika%d" % (numer_grafiki + 1)
	var wybrany_przycisk = element.get_node(wybrana_nazwa)
	wybrany_przycisk.modulate = Color.YELLOW


func _sprawdz_wybory() -> void:
	# Sprawdzenie, czy wybrano grafikę w każdym elemencie
	for wybor in wybrane_grafiki:
		if wybor == -1:
			wynik.text = "Najpierw wybierz grafikę w każdym elemencie."
			wynik.modulate = Color.ORANGE
			return

	# Porównanie wyborów z poprawną kombinacją
	if wybrane_grafiki == poprawna_kombinacja:
		wynik.text = "Dobrze! Wszystkie grafiki są poprawnie wybrane."
		wynik.modulate = Color.GREEN
	else:
		wynik.text = "Niepoprawna kombinacja. Spróbuj jeszcze raz."
		wynik.modulate = Color.RED
