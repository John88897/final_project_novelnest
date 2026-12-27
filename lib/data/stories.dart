import 'package:final_project_novelnest/model/choiceSection.dart';
import 'package:final_project_novelnest/model/interactiveStory.dart';
import 'package:final_project_novelnest/model/storySection.dart';
import 'package:final_project_novelnest/model/storySession.dart';

/// Three small stories so the app has something to read.
List<InteractiveStory> sampleStories() => [
      InteractiveStory(
        id: 'forest',
        title: 'The Lost Forest',
        startSectionId: 'start',
        sections: [
          StorySection(
            id: 'start',
            text: 'You wake at the edge of a dark forest with no memory of how '
                'you got there. The path splits in two.',
            choices: const [
              Choice('Follow the glowing lights', 'lights'),
              Choice('Walk along the river', 'river'),
            ],
          ),
          StorySection(
            id: 'lights',
            text: 'The lights are lanterns leading to a small cabin. An old '
                'woman waves to you from the porch.',
            choices: const [
              Choice('Accept her offer of tea', 'tea'),
              Choice('Ask her for directions home', 'directions'),
            ],
          ),
          StorySection(
            id: 'river',
            text: 'The river is calm. A small boat is tied to the bank, and '
                'a wooden bridge crosses a little further on.',
            choices: const [
              Choice('Take the boat', 'boat'),
              Choice('Cross the bridge', 'bridge'),
            ],
          ),
          StorySection(
            id: 'tea',
            text: 'The tea is warm and sweet. She tells you the forest keeps '
                'travellers safe until morning. You sleep soundly, and at '
                'sunrise the way home is clear.',
          ),
          StorySection(
            id: 'directions',
            text: 'She draws a map in the dust with her cane. Following it, '
                'you reach your village by noon.',
          ),
          StorySection(
            id: 'boat',
            text: 'The boat drifts into a silver mist and carries you to a '
                'hidden lake. You are not sure you ever want to leave.',
          ),
          StorySection(
            id: 'bridge',
            text: 'The bridge groans but holds. On the far side you find the '
                'road, and it leads straight home.',
          ),
        ], imagePath: 'assets/images/image1.png',
      ),
      InteractiveStory(
        id: 'train',
        title: 'Midnight Train',
        startSectionId: 'station',
        sections: [
          StorySection(
            id: 'station',
            text: 'It is midnight and the station is empty. A single train '
                'waits with its doors open.',
            choices: const [
              Choice('Board the train', 'board'),
              Choice('Wait for the next one', 'wait'),
            ],
          ),
          StorySection(
            id: 'board',
            text: 'The doors close behind you. The only other passenger is '
                'the conductor, who nods politely.',
            choices: const [
              Choice('Ask where the train goes', 'ask'),
              Choice('Sit quietly', 'sit'),
            ],
          ),
          StorySection(
            id: 'wait',
            text: 'No other train ever comes. At dawn you walk home, '
                'wondering what you missed.',
          ),
          StorySection(
            id: 'ask',
            text: '"Everywhere you have forgotten," the conductor smiles. '
                'The window fills with the places of your childhood.',
          ),
          StorySection(
            id: 'sit',
            text: 'The rhythm of the wheels puts you to sleep. You wake in '
                'your own bed with a ticket in your hand.',
          ),
        ], imagePath: 'assets/images/image2.png',
      ),
      InteractiveStory(
        id: 'dragon',
        title: "The Dragon's Riddle",
        startSectionId: 'pass',
        sections: [
          StorySection(
            id: 'pass',
            text: 'A dragon blocks the mountain pass. "What follows you but '
                'never speaks?" it asks.',
            choices: const [
              Choice('A shadow', 'shadow'),
              Choice('An echo', 'echo'),
              Choice('Try to sneak past', 'sneak'),
            ],
          ),
          StorySection(
            id: 'shadow',
            text: '"Correct," the dragon yawns, and steps aside. You cross '
                'the mountain safely.',
          ),
          StorySection(
            id: 'echo',
            text: '"An echo speaks back," the dragon growls. You are '
                'escorted politely back down the mountain.',
          ),
          StorySection(
            id: 'sneak',
            text: 'The dragon is a light sleeper. You are very warm for a '
                'moment, and then there is only smoke.',
          ),
        ], imagePath: 'assets/images/image3.png',
      ),
    ];

