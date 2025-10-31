# Kart.gd (NİHAİ FİNAL KODU)
@tool
extends Control

@export var kart_verisi: CardData:
	set(value):
		kart_verisi = value
		if is_inside_tree() and kart_verisi:
			kart_guncelle()

@onready var birlik_gorseli: TextureRect = $birlikGorseli
@onready var isim_label: Label = $IsimLabel
@onready var tur_simgesi: TextureRect = $TurSimgesi
@onready var deger_label: Label = $DegerLabel

func _ready() -> void:
	if kart_verisi:
		kart_guncelle()

func kart_guncelle() -> void:
	birlik_gorseli.texture = kart_verisi.kart_gorseli
	isim_label.text = kart_verisi.kart_adi
	tur_simgesi.texture = kart_verisi.kart_turu_gorseli
	deger_label.text = str(kart_verisi.temel_hasar)
