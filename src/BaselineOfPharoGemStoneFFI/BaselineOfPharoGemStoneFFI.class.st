Class {
	#name : 'BaselineOfPharoGemStoneFFI',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfPharoGemStoneFFI',
	#package : 'BaselineOfPharoGemStoneFFI'
}

{ #category : 'baselines' }
BaselineOfPharoGemStoneFFI >> baseline: spec [

	<baseline>
	spec for: #pharo do: [
			spec
				baseline: 'VersionNumber'
				with: [ spec repository: self versionNumberUrl ];
				package: 'GemStoneFFI' with: [ spec requires: 'VersionNumber' ];
				package: 'GemStoneFFI-Tests'
				with: [ spec requires: 'GemStoneFFI' ] ]
]

{ #category : 'private' }
BaselineOfPharoGemStoneFFI >> githubUrlForGemTalkProject: projectName [

	^ 'github://GemTalk/' , projectName , ':main/src'
]

{ #category : 'private' }
BaselineOfPharoGemStoneFFI >> urlForProject: projectName [

	| projectsHome path |
	projectsHome := OSEnvironment current
		                at: 'ROWAN_PROJECTS_HOME'
		                ifAbsent: [ 
		                ^ self githubUrlForGemTalkProject: projectName ].
	path := Path / projectsHome / projectName / 'src'.
	^ path asFileReference exists
		ifFalse: [ self githubUrlForGemTalkProject: projectName ]
		ifTrue: [ 'gitlocal://' , path pathString ]
]

{ #category : 'private' }
BaselineOfPharoGemStoneFFI >> versionNumberUrl [
	^ self urlForProject: 'VersionNumber'
	
]
