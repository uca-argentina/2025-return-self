Class {
	#name : 'ShipPositionTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests - instance creation' }
ShipPositionTest >> test039WhenTryingToCreateAShipPositionWithLapLowerThanOneItRaisesError [

	TestUtils
		should: [ ShipPosition in: 0 and: 3 ]
		raiseWith: 'Ship cant be in less than first lap.'
]

{ #category : 'tests - instance creation' }
ShipPositionTest >> test040WhenTryingToCreateAShipPositionWithCellLowerThanOneItRaisesError [

	TestUtils
		should: [ ShipPosition in: 1 and: 0 ]
		raiseWith: 'Ship cant be in less than first cell.'
]
