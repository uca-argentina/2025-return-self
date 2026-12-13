Class {
	#name : 'ShipTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests - instance creation' }
ShipTest >> test005WhenTryingToCreateAShipWithAPositionLowerThanOneItRaisesError [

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

{ #category : 'tests - instance creation' }
ShipTest >> test042WhenCreatingAShipItStartsWithThreeShields [

	| aShip |
	aShip := Ship createWith: 1.

	self assert: aShip shields equals: 3
]

{ #category : 'tests' }
ShipTest >> test043AShipLosesAShield [

	| aShip |
	aShip := Ship createWith: 1.

	aShip := aShip loseShield.

	self assert: aShip shields equals: 2
]

{ #category : 'tests' }
ShipTest >> test044RestoringBringsShieldsBackToFull [

	| aShip firstAnswer secondAnswer |
	aShip := Ship createWith: 1.


	aShip := aShip loseShield.
	aShip := aShip loseShield.

	firstAnswer := aShip shields.

	aShip := aShip restoreShields.

	secondAnswer := aShip shields.

	self assert: firstAnswer equals: 1.
	self assert: secondAnswer equals: 3
]

{ #category : 'tests - instance creation' }
ShipTest >> test045WhenTryingToCreateAShipWithMoreThanThreeShieldsItRaisesError [

	TestUtils
		should: [ Ship createWith: 1 and: 1 and: 4 ]
		raiseWith: 'Cant have more than 3 shields'
]

{ #category : 'tests - instance creation' }
ShipTest >> test046WhenTryingToCreateAShipWithLessThanZeroShieldsItRaisesError [

	TestUtils
		should: [ Ship createWith: 1 and: 1 and: -1 ]
		raiseWith: 'Cant have less than 0 shields'
]

{ #category : 'tests' }
ShipTest >> test047WhenAShipWithoutShieldsLosesAnotherOneItStaysZero [

	| aShip |
	aShip := Ship createWith: 1.

	aShip := aShip loseShield.
	aShip := aShip loseShield.
	aShip := aShip loseShield.
	aShip := aShip loseShield.
	aShip := aShip loseShield.

	self assert: aShip shields equals: 0
]
