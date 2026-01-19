class_name ContenedorMonedas
extends Node

var _total_monedas: int 
var _monedas_recogidas: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_total_monedas = 0 # Empezamos de cero para contar bien
	var hijos = get_children()
	
	for hijo in hijos:
		# Verificamos si el hijo tiene la propiedad 'contenedor_monedas'
		# Si la tiene, es una moneda. Si no, lo ignoramos.
		if "contenedor_monedas" in hijo:
			hijo.contenedor_monedas = self
			_total_monedas += 1 # Solo sumamos si es moneda válida
			
	print("Monedas reales en el nivel: ", _total_monedas)

func moneda_recogida():
	_monedas_recogidas += 1
	
	if _monedas_recogidas == _total_monedas:
		get_parent().get_parent().siguiente_nivel()
