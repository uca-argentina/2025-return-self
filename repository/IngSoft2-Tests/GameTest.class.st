Class {
	#name : 'GameTest',
	#superclass : 'TestCase',
	#instVars : [
		'aShipListTemplate'
	],
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'asserting' }
GameTest >> assertPositions: actualPositions equals: expectedPositions [

	expectedPositions keysAndValuesDo: [ :key :expectedPosition |
			| actualPosition |
			(actualPositions includesKey: key) ifFalse: [
				Error signal: 'Falta la key: ' , key asString ].
			actualPosition := actualPositions at: key.
			self assert: (expectedPosition equals: actualPosition) ]
]

{ #category : 'queries - testing' }
GameTest >> playFullGameIn: aGame [

	[aGame stillPlaying ] whileTrue: [ aGame nextPlayerPlays ]
]

{ #category : 'queries - testing' }
GameTest >> playFullRoundIn: aGame and: anAmountOfPlayers [

	1 to: anAmountOfPlayers do: [ :turn | aGame nextPlayerPlays ]
]

{ #category : 'running' }
GameTest >> setUp [

	| aListOfNames |
	super setUp.

	aListOfNames := { 'Pato'. 'Mati' }.
	"To avoid repeated IDs"
	aShipListTemplate := (1 to: aListOfNames size) collect: [ :id |
		                       Ship createWith: id ]
	
]

{ #category : 'tests' }
GameTest >> test010WhenThePlayerThrowsItsShipMovesForward [

	| aGame aDie aGoalMark positions expectedPositions aBoard |
	"aShipName := 'Pato'. DEPRECATED
	aListOfNames := { 'Pato'. 'Mati' }. DEPRECATED"
	aGoalMark := 12.
	aDie := LoadedDie createWith: 6.
	"aGame := Game createWith: aShipListTemplate and: aDie and: aGoalMark."
	aBoard := Board createWith: aGoalMark.
	aGame := Game createWith: aShipListTemplate and: aDie and: aBoard.

	aGame nextPlayerPlays.

	positions := aGame retrievePositions.

	"expectedPositions := Dictionary new
		                     add: 1 -> 7;
		                     add: 2 -> 1;
		                     yourself." "DEPRECATED"
	expectedPositions := Dictionary new
		                     add: 1 -> (ShipPosition in: 1 and: 7);
		                     add: 2 -> (ShipPosition in: 1 and: 1);
		                     yourself.

	self assertPositions: positions equals: expectedPositions
]

{ #category : 'tests' }
GameTest >> test011WhenThePlayersShipIsInTheGoalMarkOrGreaterThenItWins [

	| aGame aDie aGoalMark aShip aBoard |
	"aPlayerName := 'Pato'. DEPRECATED
	aListOfNames := { 'Pato'. 'Mati' }. DEPRECATED"
	aGoalMark := 7.
	aDie := LoadedDie createWith: 6.
	"aGame := Game
		         createWith: aShipListTemplate
		         and: aDie
		         and: aGoalMark."
	aBoard := Board createWith: aGoalMark.
	aGame := Game createWith: aShipListTemplate and: aDie and: aBoard.

	aGame nextPlayerPlays.

	aShip := aShipListTemplate first.

	self assert: (aGame isWinner: aShip)
]

{ #category : 'tests' }
GameTest >> test012WhenTheGameIsPlayedAFullRoundAllPlayersShipsMoved [

	| aGame aDie aGoalMark positions expectedPositions aBoard |
	"aListOfNames := { 'Pato'. 'Mati' }. DEPRECATED"
	aGoalMark := 12.
	aDie := LoadedDie createWith: 6.
	"aGame := Game createWith: aShipListTemplate and: aDie and: aGoalMark."
	aBoard := Board createWith: aGoalMark.
	aGame := Game createWith: aShipListTemplate and: aDie and: aBoard.

	self playFullRoundIn: aGame and: aShipListTemplate size.

	"aShip := (aGame returnPlayerWithId: 1) ship.
	anotherShip := (aGame returnPlayerWithId: 2) ship. DEPRECATED"

	positions := aGame retrievePositions.

	expectedPositions := Dictionary new
		                     add: 1 -> (ShipPosition in: 1 and: 7);
		                     add: 2 -> (ShipPosition in: 1 and: 7);
		                     yourself.

	self assertPositions: positions equals: expectedPositions
]

{ #category : 'tests' }
GameTest >> test013WhenTheGameIsPlayedUntilIsFinishedTheresAWinner [

	| aGame aDie aGoalMark aShip aBoard |
	"aListOfNames := { 'Pato'. 'Mati' }. DEPRECATED"
	aGoalMark := 12.
	aDie := LoadedDie createWith: 6.
	"aGame := Game createWith: aShipListTemplate and: aDie and: aGoalMark."
	aBoard := Board createWith: aGoalMark.
	aGame := Game createWith: aShipListTemplate and: aDie and: aBoard.

	self playFullGameIn: aGame.

	aShip := aShipListTemplate first.

	self assert: (aGame isWinner: aShip)
]

{ #category : 'deprecated' }
GameTest >> test014DEPRECATED [
	" DEPRECATED
	| aGame aDie aGoalMark aShip |
	aGoalMark := 12.
	aDie := LoadedDie createWith: 6.
	aGame := Game createWith: aShipListTemplate and: aDie and: aGoalMark.

	aShip := Ship createWith: 3.

	TestUtils
		should: [ aGame ship: aShip isIn: 7 ]
		raiseWith: 'There is no ship with ID: 3.'
"

	self assert: true
]

{ #category : 'tests' }
GameTest >> test018WhenThePlayerThrowsItsShipMovesForwardWithMoreThanOneDie [

	| aGame dice aGoalMark positions expectedPositions aBoard |
	"aShipName := 'Pato'. DEPRECATED
	aListOfNames := { 'Pato'. 'Mati' }. DEPRECATED"
	aGoalMark := 12.
	dice := Dice createWith: {
			        (LoadedDie createWith: 6).
			        (LoadedDie createWith: 2) }.
	"aGame := Game createWith: aShipListTemplate and: dice and: aGoalMark."
	aBoard := Board createWith: aGoalMark.
	aGame := Game createWith: aShipListTemplate and: dice and: aBoard.

	aGame nextPlayerPlays.

	positions := aGame retrievePositions.

	expectedPositions := Dictionary new
		                     add: 1 -> (ShipPosition in: 1 and: 9);
		                     add: 2 -> (ShipPosition in: 1 and: 1);
		                     yourself.

	self assertPositions: positions equals: expectedPositions
]

{ #category : 'tests' }
GameTest >> test019WeCanKnowThePositionOfShipsInAGame [

	| aGame dice aNumberOfCells positions expectedPositions aBoard |
	aNumberOfCells := 12.
	dice := LoadedSequenceOfThrows createWith: {
			        (LoadedDie createWith: 6).
			        (LoadedDie createWith: 2) }.
	"aGame := Game
		         createWith: aShipListTemplate
		         and: dice
		         and: aNumberOfCells."
	aBoard := Board createWith: aNumberOfCells.
	aGame := Game createWith: aShipListTemplate and: dice and: aBoard.


	self playFullGameIn: aGame.

	positions := aGame retrievePositions.

	"expectedPositions := Dictionary new
		                     add: 1 -> (ShipPosition in: 2 and: 1); DEPRECATED, if amount of laps is 1, this cant happen, it ends at 1, 12
		                     add: 2 -> (ShipPosition in: 1 and: 3);
		                     yourself."

	expectedPositions := Dictionary new
		                     add: 1 -> (ShipPosition in: 1 and: 12);
		                     add: 2 -> (ShipPosition in: 1 and: 3);
		                     yourself.

	self assertPositions: positions equals: expectedPositions
]

{ #category : 'tests' }
GameTest >> test026WhenAShipFallsIntoAWorholeInAGameItTravelsToTheOtherEnd [

	| aGame aDie aNumberOfCells aPairOfEndpoints positions expectedPositions aBoard |
	aNumberOfCells := 12.
	aDie := LoadedDie createWith: 5.
	"aWormhole := Wormhole from: 6 to: 10." "DEPRECATED, now Game creates Wormhole internally"
	aPairOfEndpoints := { 10. 6 }.
	"aGame := Game
		         createWith: aShipListTemplate
		         and: aDie
		         and: aNumberOfCells
		         and: aPairOfEndpoints."
	aBoard := Board createWith: aNumberOfCells and: aPairOfEndpoints.
	aGame := Game createWith: aShipListTemplate and: aDie and: aBoard.

	aGame nextPlayerPlays.

	positions := aGame retrievePositions.

	expectedPositions := Dictionary new
		                     add: 1 -> (ShipPosition in: 1 and: 10);
		                     add: 2 -> (ShipPosition in: 1 and: 1);
		                     yourself.

	self assertPositions: positions equals: expectedPositions
]

{ #category : 'deprecated' }
GameTest >> test027DEPRECATED [
	"
	| aDie aNumberOfCells aNumberOfLaps aPairOfEndpoints |
	aNumberOfCells := 12.
	aNumberOfLaps := 2.
	aDie := LoadedDie createWith: 12.
	""aWormhole := Wormhole from: 6 to: 10."" ""DEPRECATED, now Game creates Wormhole internally""
	aPairOfEndpoints := { 6. 12 }.
TestUtils should: [Game
		         createWith: aShipListTemplate
		         and: aDie
		         and: aNumberOfCells
		         and: aPairOfEndpoints
		         and: aNumberOfLaps] raiseWith: 'Endpoints are out of bounds.'"

	self assert: true
]

{ #category : 'tests' }
GameTest >> test029AGameIsCreatedWithTheNumberOfLapsNeededToWin [

	| aGame aDie aNumberOfCells aNumberOfLaps aPairOfEndpoints aBoard |
	aNumberOfCells := 12.
	aNumberOfLaps := 2.
	aDie := LoadedDie createWith: 12.
	"aWormhole := Wormhole from: 6 to: 10." "DEPRECATED, now Game creates Wormhole internally"
	aPairOfEndpoints := { 6. 10 }.
	"aGame := Game
		         createWith: aShipListTemplate
		         and: aDie
		         and: aNumberOfCells
		         and: aPairOfEndpoints
		         and: aNumberOfLaps."
	aBoard := Board createWith: aNumberOfCells and: aPairOfEndpoints.
	aGame := Game createWith: aShipListTemplate and: aDie and: aNumberOfLaps and: aBoard.

	aGame nextPlayerPlays.

	self assert: aGame stillPlaying
]

{ #category : 'tests' }
GameTest >> test030WhenAShipFinishesAllLapsFirstItWins [

	| aGame aDie aNumberOfCells aNumberOfLaps aPairOfEndpoints aShip aBoard |
	aNumberOfCells := 12.
	aNumberOfLaps := 2.
	aDie := LoadedDie createWith: 11.
	"aWormhole := Wormhole from: 6 to: 10." "DEPRECATED, now Game creates Wormhole internally"
	aPairOfEndpoints := { 6. 10 }.
	"aGame := Game
		         createWith: aShipListTemplate
		         and: aDie
		         and: aNumberOfCells
		         and: aPairOfEndpoints
		         and: aNumberOfLaps."
	aBoard := Board createWith: aNumberOfCells and: aPairOfEndpoints.
	aGame := Game createWith: aShipListTemplate and: aDie and: aNumberOfLaps and: aBoard.

	self playFullGameIn: aGame.

	aShip := aShipListTemplate first.

	self deny: aGame stillPlaying.
	self assert: (aGame isWinner: aShip)
]

{ #category : 'tests' }
GameTest >> test031WhenAShipFallsIntoAWorholeInTheNextLapItStillTravelsToTheOtherEndInTheSameLap [

	| aGame dice aNumberOfCells aNumberOfLaps aPairOfEndpoints positions expectedPositions aBoard |
	aNumberOfCells := 12.
	aNumberOfLaps := 2.
	dice := LoadedSequenceOfThrows createWith: {
			        (LoadedDie createWith: 5).
			        (LoadedDie createWith: 1).
			        (LoadedDie createWith: 8) }.
	"aWormhole := Wormhole from: 6 to: 10." "DEPRECATED, now Game creates Wormhole internally"
	aPairOfEndpoints := { 10. 6 }.
	"aGame := Game
	         createWith: aShipListTemplate
	         and: dice
	         and: aNumberOfCells
	         and: aPairOfEndpoints
	         and: aNumberOfLaps"
	aBoard := Board createWith: aNumberOfCells and: aPairOfEndpoints.
	aGame := Game
		         createWith: aShipListTemplate
		         and: dice
		         and: aNumberOfLaps
		         and: aBoard.

	aGame nextPlayerPlays.
	aGame nextPlayerPlays.
	aGame nextPlayerPlays.

	positions := aGame retrievePositions.

	expectedPositions := Dictionary new
		                     add: 1 -> (ShipPosition in: 2 and: 10);
		                     add: 2 -> (ShipPosition in: 1 and: 2);
		                     yourself.

	self assertPositions: positions equals: expectedPositions
]

{ #category : 'tests - instance creation' }
GameTest >> test033WhenTryingToCreateAGameWithLessThanOneLapsItRaisesError [

	| aDie aNumberOfCells aNumberOfLaps aPairOfEndpoints aBoard |
	aNumberOfCells := 12.
	aNumberOfLaps := 0.
	aDie := LoadedDie createWith: 11.
	aPairOfEndpoints := { 10. 6 }.
	aBoard := Board createWith: aNumberOfCells and: aPairOfEndpoints.
	TestUtils
		should: [
				Game
					createWith: aShipListTemplate
					and: aDie
					and: aNumberOfLaps
					and: aBoard ]
		raiseWith: 'Laps have to be more than 0'
]

{ #category : 'tests' }
GameTest >> test041WeCanKnowTheRankingOfShipsInAGame [

	| aGame dice aNumberOfCells positions expectedPositions aBoard |
	aNumberOfCells := 12.
	dice := LoadedSequenceOfThrows createWith: {
			        (LoadedDie createWith: 2).
			        (LoadedDie createWith: 6) }.

	aBoard := Board createWith: aNumberOfCells.
	aGame := Game createWith: aShipListTemplate and: dice and: aBoard.


	self playFullGameIn: aGame.

	positions := aGame rankingPositions.

	expectedPositions := { 2. 1 } asOrderedCollection.

	self assert: positions equals: expectedPositions
]

{ #category : 'tests' }
GameTest >> test048WhenTryingToPlayNextTurnInAFinishedGameItRaisesError [

	| aGame aDie aGoalMark aBoard |
	aGoalMark := 5.
	aDie := LoadedDie createWith: 6.
	aBoard := Board createWith: aGoalMark.
	aGame := Game createWith: aShipListTemplate and: aDie and: aBoard.

	aGame nextPlayerPlays.

	TestUtils
		should: [ aGame nextPlayerPlays ]
		raiseWith: 'Game is already over.'
]
