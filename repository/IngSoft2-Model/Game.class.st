"
>>> Here I'll leave any notes or ideas for the future or for the structure, in other for other collaborators to read.

- In order to test a full round playing correctly, I must refactor the code to make game able to receive a list of players names. This refactor means the game is no longer played by 1 player.
>>> FIRST SPRINT ORDERED BY MY BROTHER IS FINISHED <<<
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

{ #category : 'deprecated' }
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
Game class >> createWith: aShipList and: aDie and: aNumberOfCells and: aWormhole [

	| shipIndex |
	shipIndex := 0.
	self validate: aNumberOfCells.
	^ self new
		  initializeWith: aShipList asOrderedCollection deepCopy
		  and: aDie
		  and: aNumberOfCells
		  and: aWormhole
		  and: 1
]

{ #category : 'creation' }
Game class >> createWith: aShipList and: aDie and: aNumberOfCells and: aWormhole and: aNumberOfLaps [

	| shipIndex |
	shipIndex := 0.
	self validate: aNumberOfCells.
	^ self new
		  initializeWith: aShipList asOrderedCollection deepCopy
		  and: aDie
		  and: aNumberOfCells
		  and: aWormhole
		  and: aNumberOfLaps
]

{ #category : 'validation' }
Game class >> validate: aGoalMark [

	aGoalMark < 4 ifTrue: [
		Error signal: 'The goal cant be nearer than 4 tiles.' ]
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
	^ (shipToVerify positionLowerThan: cells) not
]

{ #category : 'playing' }
Game >> nextPlayerPlays [

	| currentShip |
	self stillPlaying ifFalse: [  ].

	nextShipIndex := nextShipIndex \\ ships size + 1.
	currentShip := ships at: nextShipIndex.
	currentShip := currentShip moveForward: die throw.
	currentShip := wormhole applyEffectOn: currentShip.
	ships at: nextShipIndex put: currentShip
]

{ #category : 'showing' }
Game >> retrievePositions [

	^ ships inject: Dictionary new into: [ :accumulator :ship |
			  accumulator
				  add: ship retrievePosition;
				  yourself ]
]

{ #category : 'checking' }
Game >> stillPlaying [

	^ ships allSatisfy: [ :ship | ship positionLowerThan: laps * cells ]
]
