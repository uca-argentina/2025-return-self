Class {
	#name : 'ShipTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests - instance creation' }
ShipTest >> test005WhenTryingToCreateAShipWithAPositionLowerThan1ItRaisesError [

	TestUtils
		should: [ Ship createWith: 1 and: 0 ]
		raiseWith: 'Position must be greater or equal to 1.'
]

{ #category : 'tests' }
ShipTest >> test006WhenTellingTheShipToMoveForwardItChangesItsPosition [

	| aShip aDie |
	aDie := LoadedDie createWith: 6.
	aShip := Ship createWith: 1.
	aShip := aShip moveForward: aDie throw.
	self assert: (aShip isIn: 7)
]

{ #category : 'tests - instance creation' }
ShipTest >> test007WhenTryingToCreateAShipWithIdLowerThanOneItRaisesError [

	TestUtils
		should: [ Ship createWith: 0 ]
		raiseWith: 'ID must be greater than 1.'
]

{ #category : 'tests' }
ShipTest >> test038AShipCanTellPositionAndID [

	| aShip |
	aShip := Ship createWith: 1 and: 20.

	self assert: aShip id equals: 1.
	self assert: aShip position equals: 20
]
