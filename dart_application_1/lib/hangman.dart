import 'dart:io';
import 'dart:math';

void main() {
  List<String> words = [
    "BANANA",
    "EAR",
    "APPLE",
    "BLUE",
    "DESTRUCTION",
    "SECURITY",
    "CAT"
  ];

  String randomWord = words[Random().nextInt(words.length)];

  List<String> letterGuess = [];
  List<String> letterSpace = [];
  int lives = 6;
  int loopCheck = 0;
  List<String> usedLetters = [];

  for (int i = 0; i < randomWord.length; i++) {
    letterGuess.add("*");
  }

  print("Welcome to Hangman, let's start playing");

  while (letterGuess.join() != randomWord && lives > 0) {
    print("\nWord: ${letterGuess.join(" ")}");
    print("Lives left: $lives");
    print("Used letters: ${letterSpace.join(", ")}");

    while (true) {
      stdout.write("Enter a single letter: ");
      String? input = stdin.readLineSync();

      if (input == null || input.length != 1 || !RegExp(r'^[a-zA-Z]$').hasMatch(input)) {
        print("Please enter a valid single letter.");
        continue;
      }

      input = input.toUpperCase();

      if (letterSpace.contains(input)) {
        print("You already used that letter. Try again.");
        continue;
      } else {
        letterSpace.add(input);

        break;
      }
    }
    print("\n");
    if (randomWord.contains(letterSpace[letterSpace.length - 1])) {
      for (int i = 0; i < randomWord.length; i++) {
        if (randomWord[i] == letterSpace[letterSpace.length - 1]) {
          letterGuess[i] = letterSpace[letterSpace.length - 1];
        }
      }
      print("Good guess!");
    } else {
      print("Wrong guess!");
    }

    lives -= 1;
    loopCheck += 1;
  }

  if (lives == 0) {
    stdout.write("\nYou lost! The word was: $randomWord");
    return;
  } else {
    int score = lives * 10;
    stdout.write("\nWell done! Your scored: $score points!");
  }

  
}
  
