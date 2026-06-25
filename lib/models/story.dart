class StoryQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String emoji;

  const StoryQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.emoji,
  });
}

class Story {
  final String id;
  final String title;
  final String emoji;
  final String text;
  final String moral;
  final List<StoryQuestion> questions;
  final String backgroundGradientStart;
  final String backgroundGradientEnd;
  final List<String> tags;
  final String ageRange;
  final int readingMinutes;

  const Story({
    required this.id,
    required this.title,
    required this.emoji,
    required this.text,
    required this.moral,
    required this.questions,
    required this.backgroundGradientStart,
    required this.backgroundGradientEnd,
    this.tags = const [],
    this.ageRange = '5–10',
    this.readingMinutes = 3,
  });
}

final List<Story> sampleStories = [
  // ── 1. RABBIT & TORTOISE ──────────────────────────────────────
  Story(
    id: 'rabbit_tortoise',
    title: 'The Rabbit & The Tortoise',
    emoji: '🐢',
    backgroundGradientStart: '#FF6B6B',
    backgroundGradientEnd: '#FFA500',
    moral: 'Slow and steady wins the race! 🏆',
    tags: ['Animals', 'Adventure'],
    ageRange: '5–8',
    readingMinutes: 3,
    text: '''Once upon a time, in a sunny green forest filled with tall mango trees and singing birds, there lived a very speedy Rabbit. 🐇✨

The Rabbit loved to run and even more — he loved to boast!

"No one can beat me!" the Rabbit said every single day, his fluffy white tail bouncing with pride. "I am the fastest creature in this entire forest!"

One quiet afternoon, a gentle old Tortoise heard this boasting and smiled softly. "I'll race you!" said the Tortoise, in her calm and steady voice.

Everyone in the forest gathered and laughed! The squirrels giggled, the birds tweeted in amusement — a tortoise racing a rabbit? How wonderfully silly!

But the Tortoise didn't mind one bit. She simply smiled and waited at the starting line.

The race began with a big "GO!" shouted by the wise old Owl! 🎉

The Rabbit zoomed ahead so fast he became a blur of white fur! Feeling very confident — perhaps too confident — he decided to take a little nap under a shady mango tree.

"I'll still win easily," he yawned. "That slow tortoise will never catch up!" And he closed his eyes. 😴

Meanwhile, the Tortoise walked — slowly, steadily, one careful step at a time. She didn't run. She didn't rush. She simply kept going. One step, then another, then another. She never stopped. She never gave up. 🐢💪

The warm afternoon sun began to set. The Rabbit's eyes blinked open. He stretched, yawned — and then froze!

Far in the distance, he could see the Tortoise slowly crossing the FINISH LINE!

He leapt to his feet and ran faster than he'd ever run before — but it was too late.

The Tortoise had already WON! 🏁🎊

The whole forest erupted in cheers! The little Mouse danced, the Deer stomped her hooves, the Owl nodded wisely.

The Rabbit lowered his ears in shame. "I… I'm sorry," he said quietly. "I was foolish."

The Tortoise smiled kindly. "Never give up, little rabbit. Confidence is good — but effort is everything."''',
    questions: [
      StoryQuestion(
        question: 'Why did the Rabbit lose the race?',
        emoji: '🤔',
        options: [
          'He was too slow to run',
          'He stopped to take a nap',
          'He got lost in the forest',
          'He hurt his leg on a rock',
        ],
        correctIndex: 1,
        explanation: 'The Rabbit was overconfident and stopped for a nap mid-race! The Tortoise never stopped and crossed the finish line first. 🌟',
      ),
      StoryQuestion(
        question: 'What did the Tortoise do differently from the Rabbit?',
        emoji: '🐢',
        options: [
          'She ran faster than the Rabbit',
          'She took a shorter route',
          'She kept walking without stopping',
          'She asked animals for help',
        ],
        correctIndex: 2,
        explanation: 'The Tortoise\'s secret was simple — she never stopped! Steady effort beats quick bursts of energy every time. 💪',
      ),
      StoryQuestion(
        question: 'What is the moral of this story?',
        emoji: '💡',
        options: [
          'Being fast is always the best',
          'Never compete with your friends',
          'Slow and steady effort leads to success',
          'Sleep is more important than work',
        ],
        correctIndex: 2,
        explanation: 'Perseverance and consistent hard work always win! Never give up, no matter how slow your progress seems. 🏆',
      ),
    ],
  ),

  // ── 2. LION & MOUSE ───────────────────────────────────────────
  Story(
    id: 'lion_mouse',
    title: 'The Lion & The Little Mouse',
    emoji: '🦁',
    backgroundGradientStart: '#9B59B6',
    backgroundGradientEnd: '#3498DB',
    moral: 'Even small friends can help in big ways! 🐭',
    tags: ['Animals', 'Friendship'],
    ageRange: '5–9',
    readingMinutes: 3,
    text: '''Deep in the golden savanna, where the tall grasses swayed in the warm breeze, a mighty Lion slept peacefully under a wide acacia tree. 🦁😴

His golden mane rose and fell with every gentle breath. All the animals gave him a wide berth — for he was, after all, the King of the Jungle.

A tiny Mouse, however, was not paying attention. She was too busy playing a game of chase with a butterfly — and she accidentally ran right across the great Lion's nose!

"ACHOO!" The Lion sneezed so hard the trees shook! He woke up roaring in fury!

"How DARE you wake the King!" the Lion growled, raising his enormous paw high above the trembling little Mouse.

"Please, please, please spare me, great Lion!" squeaked the Mouse, her tiny heart hammering. "I didn't mean to disturb you! Please let me go, and I PROMISE — one day, I will help you!"

The Lion stared at her for a long, long moment. Then he burst out laughing — a great rumbling laugh that scared all the birds from the nearby trees.

"YOU?" he roared with amusement. "A tiny creature like you — help ME, the King of the Jungle? That is the funniest thing I have ever heard!"

But he was in a good mood now, so he gently moved his paw and let the little Mouse go free. 🐭

The Mouse scurried away as fast as her tiny legs could carry her, her heart full of gratitude.

Days turned into weeks. Then one bright afternoon, the peace of the savanna was shattered by a ROAR of despair!

The Lion had walked directly into a hunter's trap! Heavy ropes tangled around him, tighter and tighter the more he struggled. 😱 He roared until his voice was hoarse, but no one came. He was completely stuck.

Miles away, the little Mouse heard those desperate roars echoing through the tall grass. She recognised that voice.

Without a second thought, she ran — faster than she had ever run in her whole tiny life.

She found the Lion, enormous and helpless, tangled in thick ropes. Most animals would have run away. But the Mouse didn't hesitate for even a single second.

She set her sharp little teeth to work — nibble, nibble, nibble! 🦷 Strand by strand, rope by rope.

Her jaw ached. Her tiny body trembled with effort. But she did not stop.

And then — SNAP! The last rope gave way!

The Lion was FREE! 🎊🎉

He shook his magnificent mane, stretched his great body, and looked down at the little Mouse with the most humble expression any animal had ever seen on a lion's face.

"Thank you, little friend," the Lion said softly, his voice full of wonder. "I was so wrong to laugh at you. You saved my life."

The Mouse smiled her tiny smile. "Everyone matters, great Lion. No matter how small."''',
    questions: [
      StoryQuestion(
        question: 'How did the Mouse accidentally wake the Lion?',
        emoji: '😴',
        options: [
          'She sang a very loud song',
          'She ran across his nose',
          'She dropped a heavy fruit on him',
          'She shook the acacia tree',
        ],
        correctIndex: 1,
        explanation: 'The little Mouse was playing and accidentally scurried right across the sleeping Lion\'s nose, making him sneeze and wake up! 🌟',
      ),
      StoryQuestion(
        question: 'How did the Mouse help the Lion escape?',
        emoji: '🐭',
        options: [
          'She roared loudly to scare the hunters',
          'She called all the other animals',
          'She chewed through the ropes with her teeth',
          'She ran to the village for help',
        ],
        correctIndex: 2,
        explanation: 'The clever Mouse used her tiny but sharp teeth to nibble through the strong ropes — one strand at a time — until the Lion was free! 💪',
      ),
      StoryQuestion(
        question: 'What important lesson did the Lion learn?',
        emoji: '💛',
        options: [
          'Mice are the strongest animals',
          'Never sleep under an acacia tree',
          'Even small beings can do great things',
          'Hunters are always nearby',
        ],
        correctIndex: 2,
        explanation: 'The Lion learned never to judge by size! Kindness comes back around, and everyone — big or small — has something wonderful to offer. 🤝',
      ),
    ],
  ),

  // ── 3. THE GOLDEN GOOSE ───────────────────────────────────────
  Story(
    id: 'golden_goose',
    title: 'The Goose & Golden Eggs',
    emoji: '🪿',
    backgroundGradientStart: '#F9CA24',
    backgroundGradientEnd: '#F0932B',
    moral: 'Greed destroys what patience builds! 💛',
    tags: ['Animals', 'Adventure'],
    ageRange: '6–10',
    readingMinutes: 4,
    text: '''Once upon a time, in a small village surrounded by green fields, there lived a farmer named Raju and his wife Meena. They were kind and hardworking, but also quite poor. 🌾

One morning, Raju went to his henhouse and found something extraordinary — a beautiful, shimmering goose, with feathers like sunshine, sitting calmly in the corner.

"Where did YOU come from?" Raju asked, scratching his head.

The very next morning, Raju discovered something even more extraordinary — the magical goose had laid an egg. But this was no ordinary egg. It was solid GOLD! ✨

Raju and Meena could hardly believe their eyes. They sold the golden egg at the market for a wonderful price, and for the first time in years, they had plenty of food on their table.

Every single morning after that, the goose laid one beautiful golden egg. Each day, Raju and Meena sold it, and slowly, they became comfortable — then comfortable became rich, and rich began to feel like not enough.

"One egg a day is too slow!" said Meena one evening, her eyes glittering. "Just think — the goose must have DOZENS of golden eggs inside her! If we opened her up right now, we could have them ALL at once!"

Raju hesitated. Something felt very wrong about this idea. But greed has a way of silencing the wise voice inside us.

So they did it. They opened up the golden goose. 😢

But inside? There was nothing. Nothing golden. Nothing magical. Just like any ordinary goose.

The golden goose was gone. The golden eggs were gone. And Raju and Meena were left with nothing but silence and regret. 💔

They had destroyed, in one greedy moment, the most precious gift they had ever been given.

Raju sat down heavily and buried his face in his hands. "What have we done?" he whispered.

From that day on, they worked hard with what little they had left — and they never forgot the lesson the golden goose had taught them.''',
    questions: [
      StoryQuestion(
        question: 'What was special about the goose?',
        emoji: '🪿',
        options: [
          'It could fly very high in the sky',
          'It laid one golden egg every day',
          'It could talk to the farmer',
          'It was made entirely of gold',
        ],
        correctIndex: 1,
        explanation: 'The magical goose laid one solid golden egg every single morning — a steady, wonderful gift that made the farmer rich over time! ✨',
      ),
      StoryQuestion(
        question: 'Why did the farmer and his wife make a big mistake?',
        emoji: '😢',
        options: [
          'They sold the goose to a neighbour',
          'They forgot to feed the goose',
          'They got greedy and wanted all the eggs at once',
          'They lost the golden eggs at the market',
        ],
        correctIndex: 2,
        explanation: 'Greed made them impatient! They wanted everything at once instead of being grateful for the one golden egg they received every day. 💔',
      ),
      StoryQuestion(
        question: 'What is the lesson of this story?',
        emoji: '💡',
        options: [
          'Geese are magical creatures',
          'Always open things to see what\'s inside',
          'Be patient and grateful — greed destroys good things',
          'Farmers should not keep geese',
        ],
        correctIndex: 2,
        explanation: 'Patience and gratitude protect the good things in our life. Greed is a trap — it makes us lose what we already have! 🌟',
      ),
    ],
  ),

  // ── 4. THE CROW & THE PITCHER ─────────────────────────────────
  Story(
    id: 'crow_pitcher',
    title: 'The Clever Crow',
    emoji: '🐦‍⬛',
    backgroundGradientStart: '#6C63FF',
    backgroundGradientEnd: '#3FA7D6',
    moral: 'Where there is a will, there is a way! 🧠',
    tags: ['Animals', 'Adventure'],
    ageRange: '5–9',
    readingMinutes: 3,
    text: '''It was the hottest summer anyone in the forest could remember. The sun blazed like a furnace, the rivers ran dry, and the leaves hung limp on the trees. 🌞

A crow named Kalo flew desperately through the scorching sky, her throat parched with thirst. She had been searching for water for hours. Every pond was dry. Every stream was nothing but cracked mud.

"Water… I must find water," Kalo croaked, her voice barely a whisper now. 🐦‍⬛

Just as she was beginning to lose hope, she spotted something in the garden of an old house — a tall clay pitcher! 

With the last of her strength, she swooped down and perched on its rim. She peered inside with her bright, clever eyes.

There WAS water inside! But only a little — just a thin layer at the very bottom. No matter how far she stretched her long beak, she couldn't reach it. 💧

Kalo sat on the rim of the pitcher and thought. She was tired. She was thirsty. It would have been easy to give up.

But Kalo was a clever crow.

She looked around the garden. And there — scattered all around her — were small pebbles! 🪨

A wonderful idea sparked in her mind like a tiny flame.

She picked up a pebble in her beak and dropped it into the pitcher. CLINK!

Then another. And another. CLINK! CLINK! CLINK!

With every pebble, the water rose a tiny bit higher. Kalo worked and worked, pebble by pebble, never stopping, never despairing.

Until — finally — the water rose all the way to the top of the pitcher!

Kalo drank and drank until her thirst was completely gone. 💙

She spread her wings and flew up into the blue sky, cawing with joy.

She had been too small and the water too low — but she had used her mind, and her mind had found a way.''',
    questions: [
      StoryQuestion(
        question: 'Why couldn\'t the crow drink the water at first?',
        emoji: '🤔',
        options: [
          'The water was too hot to drink',
          'Another animal was guarding it',
          'The water level was too low to reach',
          'The pitcher was sealed shut',
        ],
        correctIndex: 2,
        explanation: 'There was only a little water at the bottom of the tall pitcher — Kalo\'s beak couldn\'t reach it no matter how hard she tried! 💧',
      ),
      StoryQuestion(
        question: 'What clever solution did the crow use?',
        emoji: '💡',
        options: [
          'She broke the pitcher with a stone',
          'She dropped pebbles in to raise the water level',
          'She waited for rain to fill the pitcher',
          'She asked a giraffe to help her reach',
        ],
        correctIndex: 1,
        explanation: 'Brilliant thinking! By dropping pebbles into the pitcher one by one, Kalo raised the water level until she could finally drink. 🪨',
      ),
      StoryQuestion(
        question: 'What quality helped the crow succeed?',
        emoji: '🌟',
        options: [
          'Her ability to fly very fast',
          'Her beautiful singing voice',
          'Her cleverness and patience',
          'Her very long beak',
        ],
        correctIndex: 2,
        explanation: 'Kalo used her sharp mind and never gave up! Intelligence combined with patience is one of the most powerful tools anyone can have. 🧠',
      ),
    ],
  ),

  // ── 5. THE KIND WOODCUTTER ────────────────────────────────────
  Story(
    id: 'woodcutter_axe',
    title: 'The Honest Woodcutter',
    emoji: '🪓',
    backgroundGradientStart: '#1ABC9C',
    backgroundGradientEnd: '#27AE60',
    moral: 'Honesty is always rewarded! 🌿',
    tags: ['Magic', 'Adventure', 'Friendship'],
    ageRange: '6–10',
    readingMinutes: 4,
    text: '''In a forest where ancient trees grew so tall their tops touched the clouds, there lived a young woodcutter named Arjun. 🌳

Arjun was not rich. He had only one possession that truly mattered — his iron axe, which his father had given him before he passed away.

Every day, Arjun would walk deep into the forest, chop wood honestly and carefully, then sell it at the market to buy simple food. He was poor, but he was happy — and he was always, always honest.

One afternoon, Arjun was chopping wood near the edge of a beautiful lake that shimmered like a mirror. He raised his axe high — and his grip slipped.

SPLASH! The axe flew from his hands and sank into the deep, dark water. 😱

Arjun stared at the ripples spreading across the surface. His heart sank with the axe.

"No, no, no!" he cried, tears streaming down his dusty cheeks. "That axe was all I had! Without it, how will I work? How will I eat?" He buried his face in his hands and wept.

Suddenly, the water began to glow. A shimmering figure rose from the lake — a kind-faced water spirit with flowing hair like silver ribbons. 🌊✨

"Why do you weep, young woodcutter?" the spirit asked gently.

Arjun wiped his eyes and told his story honestly.

The spirit nodded, dipped into the water, and rose holding an axe of pure, brilliant GOLD, glinting in the afternoon sun. "Is this your axe?"

Arjun stared at it. His eyes went wide. But he shook his head firmly. "No. That is not mine."

The spirit smiled and dipped again, rising with a silver axe, beautiful as moonlight. "Is this your axe?"

Again, Arjun shook his head. "No. That is not mine either."

The spirit disappeared beneath the surface once more — and came back holding Arjun's plain, worn iron axe.

"THAT is my axe!" Arjun cried out joyfully, reaching forward with both hands.

The water spirit's face broke into the most radiant smile. "You are an honest young man, Arjun. Because you told the truth when lies could have made you rich — you shall have ALL THREE."

And so Arjun returned home that evening, the golden axe and silver axe and his beloved iron axe resting across his shoulders, his heart lighter than it had ever been. 🌟

He never forgot: honesty always finds its reward.''',
    questions: [
      StoryQuestion(
        question: 'How did Arjun lose his axe?',
        emoji: '🪓',
        options: [
          'A thief stole it from him',
          'It slipped into the lake while he was working',
          'He sold it at the market',
          'A strong wind blew it away',
        ],
        correctIndex: 1,
        explanation: 'Arjun\'s grip slipped while he was chopping wood near the lake, and his precious axe flew into the deep water! 😱',
      ),
      StoryQuestion(
        question: 'Why did the water spirit reward Arjun with all three axes?',
        emoji: '✨',
        options: [
          'Because he was the best woodcutter',
          'Because he cried the loudest',
          'Because he was completely honest and refused the gold and silver axes',
          'Because he had worked in the forest for many years',
        ],
        correctIndex: 2,
        explanation: 'Arjun told the truth even when lying could have made him rich! That honesty and integrity is exactly what the spirit wanted to reward. 🌟',
      ),
      StoryQuestion(
        question: 'What does this story teach us?',
        emoji: '💎',
        options: [
          'Always work near water for good luck',
          'Golden tools are better than iron ones',
          'Honesty and integrity always bring great rewards',
          'Water spirits live in every lake',
        ],
        correctIndex: 2,
        explanation: 'Honesty is truly the best policy! Even when telling the truth is hard, it always leads to greater rewards than dishonesty ever could. 💚',
      ),
    ],
  ),

  // ── 6. THE STARS AND THE SEA ──────────────────────────────────
  Story(
    id: 'starfish_story',
    title: 'The Girl & The Starfish',
    emoji: '⭐',
    backgroundGradientStart: '#0F3460',
    backgroundGradientEnd: '#533483',
    moral: 'Every small act of kindness matters! 💙',
    tags: ['Adventure', 'Friendship', 'Magic'],
    ageRange: '5–10',
    readingMinutes: 3,
    text: '''One early morning, as the golden sun was just peeking over the edge of the ocean, a young girl named Priya walked along a beautiful beach. 🌅

The tide had gone out during the night, and all along the sand — as far as her eyes could see — thousands and thousands of starfish lay stranded. They had been washed up by the waves and could not get back to the sea. Under the growing heat of the morning sun, they would dry out. 💙

Priya felt her heart squeeze tight. She knelt down, picked up one starfish carefully in both hands, and walked to the water's edge. She placed it gently in the cool waves and watched it float away to safety.

She walked back and picked up another. 

And another.

An old fisherman was mending his nets nearby. He watched the little girl for a while, then walked over. He looked at the thousands upon thousands of starfish still covering the beach.

"Little girl," he said kindly, but with a sigh, "there are too many. You cannot possibly save them all. What difference does it make?"

Priya bent down and picked up another starfish. She looked at it for a long, quiet moment.

Then she walked to the water, placed it gently in the waves, and watched it swim away free.

She turned to the fisherman and smiled. ⭐

"It made a difference to THAT one," she said simply.

The fisherman was silent. He looked at the starfish in the water, now free, swimming away. He looked at the little girl's calm, certain face.

Then, slowly, a smile spread across his weathered face. He set down his net, bent down, picked up a starfish, and walked to the water's edge.

Together, the old fisherman and the young girl worked side by side all morning long. 🌊

They could not save every starfish. But every single one they saved — mattered.''',
    questions: [
      StoryQuestion(
        question: 'Why were the starfish in danger?',
        emoji: '⭐',
        options: [
          'Sharks were hunting them in the water',
          'They were stranded on the beach and would dry out in the sun',
          'A storm was coming towards the shore',
          'Fishermen were collecting them in nets',
        ],
        correctIndex: 1,
        explanation: 'The tide had left thousands of starfish stranded on the hot sand, far from the water. Without help, the morning sun would dry them out. 💙',
      ),
      StoryQuestion(
        question: 'What did Priya say when the fisherman said she couldn\'t save them all?',
        emoji: '💬',
        options: [
          '"You are right, I should stop trying"',
          '"I will save every single one!"',
          '"It made a difference to that one"',
          '"Can you help me build a wall?"',
        ],
        correctIndex: 2,
        explanation: 'Priya\'s wise answer showed that every individual act of kindness matters deeply — even if we can\'t solve every problem in the world! 🌟',
      ),
      StoryQuestion(
        question: 'What did the fisherman do after Priya\'s answer?',
        emoji: '🎣',
        options: [
          'He went back to mending his nets',
          'He told the villagers to come and help',
          'He joined Priya and helped save starfish too',
          'He brought his boat to scoop them up',
        ],
        correctIndex: 2,
        explanation: 'Priya\'s simple wisdom inspired the old fisherman! He put down his net and joined her, showing how one kind action can inspire many more. 🤝',
      ),
    ],
  ),
];
