import 'dart:math';

class MotivationalMessages {
  static const List<String> primaryMessages = [
    "Great job on finishing %d reps of push-ups!",
    "Awesome work completing %d push-ups!",
    "%d push-ups crushed! Well done!",
    "You nailed those %d push-ups!",
    "Strong work on %d push-ups!"
  ];

  static const List<String> secondaryMessages = [
    "You've unlocked new strength!",
    "Your persistence is paying off!",
    "One step closer to your goals!",
    "Your form is looking sharp!",
    "Keep up the amazing work!",
    "Progress feels good, doesn't it?"
  ];

  static String getRandomPrimary(int reps) {
    final randomIndex = Random().nextInt(primaryMessages.length);
    return primaryMessages[randomIndex].replaceAll('%d', reps.toString());
  }

  static String getRandomSecondary() {
    final randomIndex = Random().nextInt(secondaryMessages.length);
    return secondaryMessages[randomIndex];
  }
}
