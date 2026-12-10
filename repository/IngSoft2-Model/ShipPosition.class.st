"
An object meant to solve the inconvenience for Ship to not know what lap is (Game responsibility, for now)
"
Class {
	#name : 'ShipPosition',
	#superclass : 'Object',
	#instVars : [
		'lap',
		'cell'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'creation' }
ShipPosition class >> in: aLap and: aCellNumber [

	self validate: aLap and: aCellNumber.
	^ self new initializeWith: aLap and: aCellNumber
]

{ #category : 'validation' }
ShipPosition class >> validate: aLap and: aCellNumber [ 
	aLap >= 1 ifFalse: [ Error signal: 'Ship cant be in less than first lap.' ].
	aCellNumber >= 1 ifFalse: [ Error signal: 'Ship cant be in less than first cell.' ]
]

{ #category : 'accessing' }
ShipPosition >> cell [

	^ cell
]

{ #category : 'comparing' }
ShipPosition >> equals: otherShipPosition [

	^ lap = otherShipPosition lap and: cell = otherShipPosition cell
]

{ #category : 'initialization' }
ShipPosition >> initializeWith: aLap and: aCellNumber [

	lap := aLap.
	cell := aCellNumber
]

{ #category : 'accessing' }
ShipPosition >> lap [

	^ lap
]
