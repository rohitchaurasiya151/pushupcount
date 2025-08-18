class AppStrings {
  // Splash Screen
  static const String splashTitle = "PushCount";
  // First Landing Screen
  static const String welcomeToPushUpPal = "Welcome to\nPushCount!";
  static const String buildStrengthAndTrack =
      "Build strength and track your progress,\none push-up at a time.";
  static const String getStarted = "Get Started";

  // Complate Setup Screen
  static const String youAreAllSet = "You're All Set!";
  static const String yourPersonalizedPlan =
      "Your Personalized Plan Starts Now.";
  static const String finish = "Finish";

  // Current Pushup Screen
  static const String howManyPushups =
      "How Many Push-Ups\nCan You Do Right Now?";
  static const String currentPushupHint = "Current Pushup*";
  static const String pushupValidationMessage = "Value Must Be Greater Than 0";
  static const String next = "Next";
  static const String back = "Back";
  static const String save = "Save";

  // Bottom NavBar Lable
  static const String navWorkout = "Workout";
  static const String navProgress = "Progress";
  static const String navSettings = "Settings";

  // GoalScreen
  static const String whatsYourGoal = "What's Your Goal?";
  static const String yourGoalHint = "Your Goal*";
  static const String goalValidationMessage =
      "Goal Must Be Greater Than Current Max";
  static const String continueText = "Continue";

  // Workout Screen Strings
  static const String todaysWorkout = "Today’s Workout";
  static const String workoutWeekProgress = "Workout 3 of Week 2";
  static const String markWorkoutComplete = "Mark Workout Complete";
  static const String workoutCompleted = "Workout Completed";
  static const String restBetweenSets = "Rest 1-2 Mins Between Sets.";
  static const String workout = "Workout";
  static const String ofWeek = "of Week";
  static const String week = "Week";
  static const String startSet = "Start Set";
  static const String invalidWorkoutDay = "Invalid workout day";
  static const String completedStrtingWeek = "completed! Starting Week";
  static const String failedToResetWorkoutSchedule =
      "Failed to reset workout schedule";
  static const String workourCompleteNextWorkoutOn =
      "Workout completed! Your next workout is on";
  static const String workoutCompletedSeeYouOn =
      "Workout completed! See you on ";
  static const String completeAllSet =
      "Please complete all sets before finishing.";
  static const String todayIsNotWorkoutDay =
      "Today is not your workout day. Next workout is";
  static const String todaysWorkoutComplete =
      "You already crushed your workout 💪 — next one is on";
  static const String previousSetMustBeComplete =
      "The previous set must be completed before continuing.";

  // Workout Dialog Strings
  static String setCompleteTitle(int setNumber) => "Set $setNumber Complete!";
  static String setCompleteSubtitle(int reps) =>
      "Great job on finishing $reps reps of push-ups! 💪";
  static const String setCompleteSemiSubtitle =
      "You've unlocked the first step toward building strength and discipline.";
  static String startNextSet(int nextSet) => "Start Set  ${nextSet + 1}";
  static const String finishWorkout = "Finish Workout";
  static const String reps = "Reps";
  static const String wellGetBackToYou =
      "We’ll get back to you as soon as possible.";

  // ProgressScreen
  static const String yourProgress = "Your Progress";
  static const String toGoal = "To Goal";
  static const String startingMax = "Starting Max";
  static const String currentMax = "Current Max";
  static const String goal = "Goal";
  static const String weeksDone = "Weeks Done";
  static const String weeksLeft = "Weeks Left";

  // setting screen
  static const String account = "ACCOUNT";
  static const String cancel = "Cancel";
  static const String choose_2_5_training_days = "Choose 2-5 training Days";
  static const String contact_support = "Contact Support";
  static const String CURRENT = "CURRENT";
  static const String current_goal = "Current Goal";
  static const String current_pushup_max = "Current Pushup Max";
  static const String fifteen_reps = "15 Reps";
  static const String GOAL = "GOAL";
  static const String if_you_are_facing_any_issues =
      "If you're facing any issues, feel free to\ncontact us at:";
  static const String manage_subscription = "Manage Subscription";
  static const String need_help_we_are_here = "Need Help? We’re Here for You.";
  static const String reset_progress = "Reset Progress";
  static const String reset_your_progress = "Reset Your Progress?";
  static const String setting = "Setting";
  static const String set_reminder = "Set Reminder";
  static const String support_email = "support@example.com";
  static const String this_will_permanently_erase =
      "This will permanently erase all your current progress, including saved workouts, challenges, and achievements. This action cannot be undone.";
  static const String training_days = "TRAINING DAYS";
  static const String thirty_reps = "30 Reps";
  static const String yes_reset_everything = "Yes, Reset Everything";

  // Workout Reminder Screen
  static const String workoutReminders = "Workout Reminders";

  static const String enableNotification = "Enable notification";
  static const String reminderSubText =
      "You'll be reminded on your selected training days & time.";
  static const String monday = "Monday";
  static const String wednesday = "Wednesday";
  static const String friday = "Friday";
  static const String setTime = "Set Time";
  static const String apply = "Apply";

  // Subscription Screen Strings
  static const String subscriptionTitle = "Go Pro To Keep\nProgressing!";
  static const String subscriptionSubtitle =
      "Unlock premium workouts, challenges,\nand progress insights.";
  static const String personalizedPlans = "Personalized Plans";
  static const String personalizedPlansDesc =
      "Stay on track with custom routines\nbuilt just for you.";
  static const String workoutRemindersDesc =
      "Never miss a session get gentle\nnudges to move.";
  static const String progressTracking = "Progress Tracking";
  static const String progressTrackingDesc =
      "See how far you've come and where\nyou're headed next.";
  static const String startSubscriptionButton =
      "\$2.99/month\nStart Subscription";
  static const String freeTrialNote = "7-day free trial starts automatically.";
  static const String restorePurchase = "Restore Purchase";
}
