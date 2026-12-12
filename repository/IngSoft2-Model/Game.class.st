"
>>> Here I'll leave any notes or ideas for the future or for the structure, in other for other collaborators to read.

- In order to test a full round playing correctly, I must refactor the code to make game able to receive a list of players names. This refactor means the game is no longer played by 1 player.

"
Class {
	#name : 'Game',
	#superclass : 'Object',
	#instVars : [
		'ships',
		'nextShipIndex',
		'wormhole',
		'cells',
		'laps',
		'dice',
		'board'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'creation' }
Game class >> createWith: aShipList and: dice and: lapsToWin and: aBoard [

	| shipIndex |
	shipIndex := 0.
	self validate: lapsToWin.
	^ self new
		  initializeWith: aShipList asOrderedCollection deepCopy
		  and: dice
		  and: lapsToWin
		  and: aBoard
]

{ #category : 'validation' }
Game class >> validate: lapsToWin [

	lapsToWin < 1 ifTrue: [ Error signal: 'Laps have to be more than 0' ]
]

{ #category : 'initialization' }
Game >> initializeWith: aShipList and: aSetOfDice and: aNumberOfLaps and: aBoard [

	dice := aSetOfDice.
	ships := aShipList.
	nextShipIndex := 0.
	board := aBoard.
	laps := aNumberOfLaps
]

{ #category : 'testing' }
Game >> isWinner: aShip [

	| shipToVerify |
	shipToVerify := ships detect: [ :ship | ship equals: aShip ].
	^ (shipToVerify positionLowerThan: laps * cells) not
]

{ #category : 'playing' }
Game >> nextPlayerPlays [

	| currentShip |
	self stillPlaying ifFalse: [  ].

	nextShipIndex := nextShipIndex \\ ships size + 1.
	currentShip := ships at: nextShipIndex.
	currentShip := currentShip moveForward: dice throw.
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
