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
Board class >> createWith: cellsPerLap and: aPairOfEndpoints [

	| aWormhole |
	aWormhole := Wormhole with: aPairOfEndpoints.
	self
		validate: cellsPerLap
		and: aPairOfEndpoints asOrderedCollection sort.
	^ self new initializeWith: cellsPerLap and: aWormhole
]

{ #category : 'validation' }
Board class >> validate: aNumberOfCells and: aPairOfEndpoints [

	aNumberOfCells < 4 ifTrue: [
		Error signal: 'The goal cant be nearer than 4 tiles.' ].
	((aPairOfEndpoints first between: 2 and: aNumberOfCells - 1) and:
		 (aPairOfEndpoints last between: 2 and: aNumberOfCells - 1))
		ifFalse: [ Error signal: 'Endpoints are out of bounds.' ]
]

{ #category : 'deprecated' }
Board >> applyEffectOn: aShip [

	| cellOfShip modifiedShip |
	cellOfShip := self cellOf: aShip.
	(wormhole checkTriggersAt: cellOfShip) ifFalse: [ ^ aShip ].
	modifiedShip := wormhole applyEffectOn: aShip at: cellOfShip
]

{ #category : 'accessing' }
Board >> cellOf: aShip [

	| amountOfCellsAdvanced |
	amountOfCellsAdvanced := aShip retrievePosition value.
	^ amountOfCellsAdvanced - 1 \\ cells + 1
]

{ #category : 'calculating' }
Board >> cellsInLaps: aNumberOfLaps [
    ^ aNumberOfLaps * cells
]

{ #category : 'initialization' }
Board >> initializeWith: cellsPerLap and: aWormhole [

	cells := cellsPerLap.
	wormhole := aWormhole
]

{ #category : 'accessing' }
Board >> lapOf: aShip [

	| amountOfCellsAdvanced |
	amountOfCellsAdvanced := aShip retrievePosition value.
	^ amountOfCellsAdvanced - 1 // cells + 1
]

{ #category : 'accessing' }
Board >> locationOf: aShip [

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
