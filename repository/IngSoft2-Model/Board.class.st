"
Object made to extract the amount of responsibilities handled by Game, in order to reduce complexity and gain reusability through polymorphism.
"
Class {
	#name : 'Board',
	#superclass : 'Object',
	#instVars : [
		'cells',
		'wormhole'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'creation' }
Board class >> createWith: cellsPerLap [

	self validate: cellsPerLap.
	^ self new initializeWith: cellsPerLap and: NoEffect new
]

{ #category : 'creation' }
Board class >> createWith: cellsPerLap and: aPairOfEndpoints [

	| aWormhole |
	aWormhole := Wormhole with: aPairOfEndpoints.
	self
		validate: cellsPerLap
		and: aPairOfEndpoints asOrderedCollection sort.
	^ self new initializeWith: cellsPerLap and: aWormhole
]

{ #category : 'validation' }
Board class >> validate: aNumberOfCells [

	aNumberOfCells < 4 ifTrue: [
		Error signal: 'The goal cant be less than 4 tiles.' ]
]

{ #category : 'validation' }
Board class >> validate: aNumberOfCells and: aPairOfEndpoints [

	self validate: aNumberOfCells.
	((aPairOfEndpoints first between: 2 and: aNumberOfCells - 1) and:
		 (aPairOfEndpoints last between: 2 and: aNumberOfCells - 1))
		ifFalse: [ Error signal: 'Endpoints are out of bounds.' ]
]

{ #category : 'events-triggering' }
Board >> applyEffectOn: aShip [

	^ wormhole applyEffectOn: aShip at: (self cellOf: aShip)
]

{ #category : 'calculating' }
Board >> cellOf: aShip [

	| amountOfCellsAdvanced |
	amountOfCellsAdvanced := aShip retrievePosition value.
	^ amountOfCellsAdvanced - 1 \\ cells + 1
]

{ #category : 'calculating' }
Board >> cellsInLaps: aNumberOfLaps [
    ^ aNumberOfLaps * cells
]

{ #category : 'positioning' }
Board >> endOfLap: aNumberOfLaps [

	^ ShipPosition in: aNumberOfLaps and: cells
]

{ #category : 'initialization' }
Board >> initializeWith: cellsPerLap and: aWormhole [

	cells := cellsPerLap.
	wormhole := aWormhole
]

{ #category : 'calculating' }
Board >> lapOf: aShip [

	| amountOfCellsAdvanced |
	amountOfCellsAdvanced := aShip retrievePosition value.
	^ amountOfCellsAdvanced - 1 // cells + 1
]

{ #category : 'positioning' }
Board >> locationOf: aShip [

	^ ShipPosition in: (self lapOf: aShip) and: (self cellOf: aShip)
]
