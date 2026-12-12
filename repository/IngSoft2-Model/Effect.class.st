"
Abstract or super class for the Null Object NoEffect and any other effect that will come in this MVP, including Wormhole
"
Class {
	#name : 'Effect',
	#superclass : 'Object',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'events-triggering' }
Effect >> applyEffectOn: aShip at: aCellNumber [

	self subclassResponsibility
]
