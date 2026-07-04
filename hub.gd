extends Control
@onready var tournament_creator: Control = $TournamentCreator
@onready var tournament: Tournament = $Tournament


func _on_tournament_creator_tournament_created(contestants: Variant) -> void:
	tournament_creator.hide()
	tournament.setup_tournament(contestants)
	tournament.show()
