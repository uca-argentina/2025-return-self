"
>>> Here I'll leave any notes or ideas for the future or for the structure, in other for other collaborators to read.

- In order to test a full round playing correctly, I must refactor the code to make game able to receive a list of players names. This refactor means the game is no longer played by 1 player.

"
Class {
	#name : 'Game',
	#superclass : 'Object',
	#instVars : [
		'die',
		'ships',
		'nextShipIndex',
		'wormhole',
		'cells',
		'laps'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'creation' }
Game class >> createWith: aShipList and: aDie and: aNumberOfCells [

	| shipIndex |
	shipIndex := 0.
	self validate: aNumberOfCells.
	^ self new
		  initializeWith: aShipList asOrderedCollection deepCopy
		  and: aDie
		  and: aNumberOfCells
		  and: NoEffect new
		  and: 1
]

{ #category : 'creation' }
Game class >> createWith: aShipList and: aDie and: aNumberOfCells and: aPairOfEndpoints [

	| shipIndex aWormhole |
	shipIndex := 0.
	aWormhole := (Wormhole with: aPairOfEndpoints).
	self validate: aNumberOfCells and: aPairOfEndpoints asOrderedCollection sort.
	^ self new
		  initializeWith: aShipList asOrderedCollection deepCopy
		  and: aDie
		  and: aNumberOfCells
		  and: (Wormhole with: aPairOfEndpoints)
		  and: 1
]

{ #category : 'creation' }
Game class >> createWith: aShipList and: aDie and: aNumberOfCells and: aPairOfEndpoints and: aNumberOfLaps [

	| shipIndex aWormhole |
	shipIndex := 0.
	aWormhole := (Wormhole with: aPairOfEndpoints).
	self validate: aNumberOfCells and: aPairOfEndpoints asOrderedCollection sort.
	^ self new
		  initializeWith: aShipList asOrderedCollection deepCopy
		  and: aDie
		  and: aNumberOfCells
		  and: aWormhole
		  and: aNumberOfLaps
]

{ #category : 'validation' }
Game class >> validate: aNumberOfCells [

	aNumberOfCells < 4 ifTrue: [
		Error signal: 'The goal cant be nearer than 4 tiles.' ]
]

{ #category : 'validation' }
Game class >> validate: aNumberOfCells and: aPairOfEndpoints [

	aNumberOfCells < 4 ifTrue: [
		Error signal: 'The goal cant be nearer than 4 tiles.' ].
	((aPairOfEndpoints first between: 2 and: aNumberOfCells - 1) and:
		 (aPairOfEndpoints last between: 2 and: aNumberOfCells - 1)) ifFalse: [
		Error signal: 'Endpoints are out of bounds.' ]
]

{ #category : 'accessing' }
Game >> cellOf: aShip [

	| amountOfCellsAdvanced |
	amountOfCellsAdvanced := aShip retrievePosition value.
	^ amountOfCellsAdvanced - 1 \\ cells + 1
]

{ #category : 'initialization' }
Game >> initializeWith: aShipList and: aDie and: aNumberOfCells and: aWormhole and: aNumberOfLaps [

	die := aDie.
	cells := aNumberOfCells.
	ships := aShipList.
	nextShipIndex := 0.
	wormhole := aWormhole.
	laps := aNumberOfLaps
]

{ #category : 'testing' }
Game >> isWinner: aShip [

	| shipToVerify |
	shipToVerify := ships detect: [ :ship | ship equals: aShip ].
	^ (shipToVerify positionLowerThan: laps * cells) not
]

{ #category : 'accessing' }
Game >> lapOf: aShip [

	| amountOfCellsAdvanced |
	amountOfCellsAdvanced := aShip retrievePosition value.
	^ amountOfCellsAdvanced - 1 // cells + 1
]

{ #category : 'accessing' }
Game >> locationOf: aShip [

	| shipPosition aLap |
	aLap := self lapOf: aShip.
	aLap > laps
		ifTrue: [
				shipPosition := ShipPosition in: laps and: cells.
				^ aShip retrievePosition key -> shipPosition ]
		ifFalse: [
				shipPosition := ShipPosition in: aLap and: (self cellOf: aShip).
				^ aShip retrievePosition key -> shipPosition ]
]

{ #category : 'playing' }
Game >> nextPlayerPlays [

	| currentShip |
	self stillPlaying ifFalse: [  ].

	nextShipIndex := nextShipIndex \\ ships size + 1.
	currentShip := ships at: nextShipIndex.
	currentShip := currentShip moveForward: die throw.
	currentShip := wormhole applyEffectOn: currentShip at: (self cellOf: currentShip).
	ships at: nextShipIndex put: currentShip
]

{ #category : 'showing' }
Game >> retrievePositions [

	^ ships inject: Dictionary new into: [ :accumulator :ship |
			  accumulator
				  add: (self locationOf: ship);
				  yourself ]
]

{ #category : 'checking' }
Game >> stillPlaying [

	^ ships allSatisfy: [ :ship | ship positionLowerThan: laps * cells ]
]
