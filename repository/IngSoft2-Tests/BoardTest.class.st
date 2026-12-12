Class {
	#name : 'BoardTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests - instance creation' }
BoardTest >> test032WhenTryingToCreateABoardWithAWormholeInTheLastCellItRaisesError [

	| aDie aNumberOfCells aNumberOfLaps aPairOfEndpoints |
	aNumberOfCells := 12.
	aNumberOfLaps := 2.
	aDie := LoadedDie createWith: 12.
	aPairOfEndpoints := { 6. 12 }.
	TestUtils
		should: [ Board createWith: aNumberOfCells and: aPairOfEndpoints ]
		raiseWith: 'Endpoints are out of bounds.'
]

{ #category : 'tests - instance creation' }
BoardTest >> test034WhenTryingToCreateABoardWithLessThanThreeCellsItRaisesError [

	| aDie aNumberOfCells aNumberOfLaps |
	aNumberOfCells := 3.
	aNumberOfLaps := 2.
	aDie := LoadedDie createWith: 2.
	TestUtils
		should: [ Board createWith: aNumberOfCells ]
		raiseWith: 'The goal cant be less than 4 tiles.'
]

{ #category : 'tests' }
BoardTest >> test035WhenAShipFallsIntoAWorholeInABoardItTravelsToTheOtherEnd [

	| aNumberOfCells aPairOfEndpoints aBoard aShip firstAnswer secondAnswer thirdAnswer fourthAnswer fifthAnswer |
	aNumberOfCells := 12.
	aPairOfEndpoints := { 10. 6 }.
	aBoard := Board createWith: aNumberOfCells and: aPairOfEndpoints.
	aShip := Ship createWith: 1.

	aShip := aShip moveForward: 1.
	aShip := aBoard applyEffectOn: aShip.

	firstAnswer := aShip isIn: 2.

	aShip := aShip moveForward: 4.
	aShip := aBoard applyEffectOn: aShip.

	secondAnswer := aShip isIn: 6.
	thirdAnswer := aShip isIn: 10.

	aShip := aShip moveForward: 1.
	aShip := aShip moveBackwards: 1.
	aShip := aBoard applyEffectOn: aShip.

	fourthAnswer := aShip isIn: 10.
	fifthAnswer := aShip isIn: 6.

	self assert: firstAnswer.
	self deny: secondAnswer.
	self assert: thirdAnswer.
	self deny: fourthAnswer.
	self assert: fifthAnswer
]

{ #category : 'tests' }
BoardTest >> test036BoardIsAbleToCalculateTheLapCellAndLocationOfAShip [

	| aNumberOfCells aBoard aShip expectedPosition actualPosition |
	aNumberOfCells := 12.
	aBoard := Board createWith: aNumberOfCells.
	aShip := Ship createWith: 1 and: 39.

	expectedPosition := ShipPosition in: 4 and: 3.
	actualPosition := aBoard locationOf: aShip.

	self assert: 3 equals: (aBoard cellOf: aShip).
	self assert: 4 equals: (aBoard lapOf: aShip).
	self assert: (expectedPosition equals: actualPosition)
]

{ #category : 'tests' }
BoardTest >> test037BoardIsAbleToTellTheMaxPositionThatAShipShouldReachToBecameWinner [

	| aNumberOfCells aBoard expectedPosition actualPosition |
	aNumberOfCells := 12.
	aBoard := Board createWith: aNumberOfCells.

	expectedPosition := ShipPosition in: 3 and: 12.
	actualPosition := aBoard endOfLap: 3.

	self assert: (expectedPosition equals: actualPosition)
]

{ #category : 'tests' }
BoardTest >> test038BoardIsAbleToCalculateTheAccumulatedAmountOfCellsInAGivenNumberOfLaps [

	| aNumberOfCells aBoard aNumberOfLaps |
	aNumberOfCells := 12.
	aNumberOfLaps := 3.
	aBoard := Board createWith: aNumberOfCells.

	self assert: 36 equals: (aBoard cellsInLaps: aNumberOfLaps)
]
