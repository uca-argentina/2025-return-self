"
A ship
"
Class {
	#name : 'Ship',
	#superclass : 'Object',
	#instVars : [
		'position',
		'id',
		'shields'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'creation' }
Ship class >> createWith: anId [
	
	self validateId: anId.
	^ self new initializeWith: anId and: 1 and: 3
]

{ #category : 'creation' }
Ship class >> createWith: anId and: aPosition [
	
	self validateId: anId.
	self validatePosition: aPosition.
	^ self new initializeWith: anId and: aPosition and: 3
]

{ #category : 'creation' }
Ship class >> createWith: anId and: aPosition and: aNumberOfShields [

	self validateId: anId.
	self validatePosition: aPosition.
	self validateShields: aNumberOfShields.
	^ self new initializeWith: anId and: aPosition and: aNumberOfShields
]

{ #category : 'validation' }
Ship class >> validateId: anId [

	anId < 1 ifTrue: [ Error signal: 'ID must be greater than 1.' ]
]

{ #category : 'validation' }
Ship class >> validatePosition: aPosition [

	aPosition < 1 ifTrue: [
		Error signal: 'Position must be greater or equal to 1.' ]
]

{ #category : 'validation' }
Ship class >> validateShields: aNumberOfShields [

	aNumberOfShields < 0 ifTrue: [
		Error signal: 'Cant have less than 0 shields' ].
	aNumberOfShields > 3 ifTrue: [
		Error signal: 'Cant have more than 3 shields' ]
]

{ #category : 'comparing' }
Ship >> equals: anotherShip [
	"This would be a complete comparison, but I'll go for another alternative since id is unique for every player
	^ id = anotherPlayer id and:
		  (name = anotherPlayer name and: (ship equals: anotherPlayer ship))"

	^ id = anotherShip id
]

{ #category : 'accessing' }
Ship >> id [

	^ id
]

{ #category : 'initialization' }
Ship >> initializeWith: anId and: aPosition and: aNumberOfShields [

	position := aPosition.
	id := anId.
	shields := aNumberOfShields
]

{ #category : 'accessing' }
Ship >> isIn: aPosition [

	^ position = aPosition
]

{ #category : 'changing state' }
Ship >> loseShield [

	| updatedShields |
	updatedShields := 0 max: shields - 1.
	^ self class createWith: id and: position and: updatedShields
]

{ #category : 'changing state' }
Ship >> moveBackwards: aDistance [

	| newPosition |
	newPosition := {
		               0.
		               (position - aDistance) } max.

	^ self class createWith: id and: newPosition
]

{ #category : 'changing state' }
Ship >> moveForward: aDistance [

	^ self class createWith: id and: position + aDistance
]

{ #category : 'accessing' }
Ship >> position [

	^ position
]

{ #category : 'comparing' }
Ship >> positionLowerThan: aNumber [

	^ position < aNumber
]

{ #category : 'changing state' }
Ship >> restoreShields [

	^ self class createWith: id and: position
]

{ #category : 'accessing' }
Ship >> shields [

	^ shields
]
