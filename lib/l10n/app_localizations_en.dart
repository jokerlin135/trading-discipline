// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Trading Discipline';

  @override
  String get navHome => 'Home';

  @override
  String get navPatterns => 'Patterns';

  @override
  String get navLog => 'Log';

  @override
  String get navSettings => 'Settings';

  @override
  String get homeEyebrow => 'Behavioral circuit breaker';

  @override
  String get homeTitle => 'Stay disciplined before you tap Buy.';

  @override
  String homeSubtitle(int count) {
    return '$count calm day(s) in a row.';
  }

  @override
  String get homeBlockedTrades => 'Blocked trades';

  @override
  String get homeResetCount => 'FOMO resets';

  @override
  String get homeStreak => 'Streak';

  @override
  String get followUpGateTitle => 'Gate follow-up';

  @override
  String get followUpResetTitle => 'Reset follow-up';

  @override
  String get followUpGateQuestion =>
      'Did you enter a trade after that gate session?';

  @override
  String get followUpResetQuestion =>
      'Did you still enter a trade after the reset?';

  @override
  String get answerNo => 'No';

  @override
  String get answerYes => 'Yes';

  @override
  String get followUpSaved => 'Saved your answer.';

  @override
  String get followUpNotificationTitle => 'Discipline check-in';

  @override
  String get followUpGateNotificationBody =>
      'Quick check-in: did you take a trade after your gate?';

  @override
  String get followUpResetNotificationBody =>
      'Quick check-in: did you still take the trade after resetting?';

  @override
  String get gateCardTitle => 'Pre-Trade Gate';

  @override
  String get gateCardHint =>
      'Open the gate before every trade to force one honest pause.';

  @override
  String get gateOpenButton => 'Open the gate';

  @override
  String get gateTitle => 'Pre-Trade Gate';

  @override
  String get gateSubtitle =>
      'All five conditions must be true before you let yourself trade.';

  @override
  String get gateStopLoss => 'I have a clear stop-loss.';

  @override
  String get gateRiskReward => 'Risk/reward is at least 1:2.';

  @override
  String get gateNotRevenge => 'This is NOT a revenge trade.';

  @override
  String get gateWaitedSetup => 'I waited for the setup and I am not chasing.';

  @override
  String get gateAcceptLoss => 'I accept losing this amount.';

  @override
  String gateProgress(int count) {
    return 'Completed $count/5 checks.';
  }

  @override
  String get gateUnlockButton => 'Unlock gate';

  @override
  String get gateDismissButton => 'Dismiss and stay honest';

  @override
  String get gateUnlockedMessage =>
      'Gate unlocked. Keep the same discipline in the trade.';

  @override
  String get gateDismissedMessage =>
      'Gate dismissed. The follow-up check is scheduled.';

  @override
  String get resetHeroTitle => 'FOMO Reset';

  @override
  String get resetHeroBody =>
      'Breathe, write down the impulse, then wait for the cooldown before acting.';

  @override
  String get resetHeroButton => 'I am feeling FOMO';

  @override
  String get resetTitle => 'FOMO Reset';

  @override
  String get resetSubtitle =>
      'Slow the impulse down before it turns into a bad trade.';

  @override
  String get resetRestored => 'Restored your reset flow after coming back.';

  @override
  String get resetIntroBody =>
      'Start a one-minute breathing cycle, then answer three forcing questions before the cooldown begins.';

  @override
  String get resetStartButton => 'Start breathing';

  @override
  String resetQuestionCounter(int current, int total) {
    return 'Question $current/$total';
  }

  @override
  String get resetAnswerHint => 'Write the shortest honest answer you can.';

  @override
  String get resetContinueButton => 'Continue';

  @override
  String get resetBreathingPhase => 'Breathe';

  @override
  String get resetQuestionPhase => 'Reflect';

  @override
  String get resetCooldownPhase => 'Cooldown';

  @override
  String get resetCompletedTitle => 'Reset complete.';

  @override
  String get resetCompletedBody =>
      'Leave the screen, do nothing for a moment, and answer the follow-up later.';

  @override
  String get resetRestartButton => 'Start another reset';

  @override
  String get resetQuestionChasing => 'What exactly am I chasing right now?';

  @override
  String get resetQuestionInvalid => 'What would make this trade invalid?';

  @override
  String get resetQuestionMiss =>
      'If I miss this trade, what actually happens?';

  @override
  String resetCooldownBody(int minutes) {
    return 'Cooldown is active for $minutes minute(s).';
  }

  @override
  String get resetReducedMotionHint => 'Reduced-motion mode is on.';

  @override
  String get onboardingTitle1 =>
      'You are not losing because you lack technique.';

  @override
  String get onboardingBody1 =>
      'Most new traders already know the setup. They still lose when emotion wins at the exact moment of entry.';

  @override
  String get onboardingTitle2 =>
      'The gate blocks impulsive trades before execution.';

  @override
  String get onboardingBody2 =>
      'You slow down, answer honestly, and create a record of what happened instead of trusting willpower.';

  @override
  String get onboardingTitle3 => 'Pick the time you usually trade.';

  @override
  String get onboardingBody3 =>
      'A private reminder arrives before your risky window so the discipline loop starts early.';

  @override
  String get onboardingTimeLabel => 'Daily reminder time';

  @override
  String get onboardingNotificationsTitle => 'Enable reminders';

  @override
  String get onboardingNotificationsBody =>
      'Use generic lock-screen copy for privacy.';

  @override
  String get onboardingContinueButton => 'Continue';

  @override
  String get onboardingFinishButton => 'Start the app';

  @override
  String get onboardingPermissionDenied =>
      'Notification permission was denied. You can turn it on later in Settings.';

  @override
  String get onboardingDisclaimerTitle => 'Important disclaimer';

  @override
  String get onboardingDisclaimerBody =>
      'This app supports behavior and emotional regulation only. It does not provide financial advice or trading signals.';

  @override
  String get dailyReminderTitle => 'Discipline reminder';

  @override
  String get dailyReminderBody =>
      'Take one honest pause before your next trade today.';

  @override
  String get logTitle => 'Emotion Log';

  @override
  String get logSubtitle =>
      'Capture what you felt before the story rewrites itself.';

  @override
  String get logEmotionSection => 'How are you feeling?';

  @override
  String get logTriggerSection => 'What triggered it?';

  @override
  String get logNoteHint => 'Optional note about what you saw or thought.';

  @override
  String get logDidTrade => 'I entered the trade anyway';

  @override
  String get logRegretSection => 'How much do you regret it?';

  @override
  String get logSaveButton => 'Save log';

  @override
  String get logRecentSection => 'Recent logs';

  @override
  String get logEmptyState =>
      'No emotion logs yet. Start with one honest entry.';

  @override
  String get logSaved => 'Emotion log saved.';

  @override
  String get emotionFrustrated => 'Frustrated';

  @override
  String get emotionAnxious => 'Anxious';

  @override
  String get emotionGreedy => 'Greedy';

  @override
  String get emotionCalm => 'Calm';

  @override
  String get emotionAngry => 'Angry';

  @override
  String get triggerTwitter => 'Twitter/X';

  @override
  String get triggerPriceAlert => 'Price alert';

  @override
  String get triggerLoss => 'Recent loss';

  @override
  String get triggerBoredom => 'Boredom';

  @override
  String get triggerNews => 'Market news';

  @override
  String get triggerOther => 'Other';

  @override
  String get patternsTitle => 'Pattern Insights';

  @override
  String get patternsSubtitle =>
      'Phase 1 keeps the review simple and brutally honest.';

  @override
  String get todayStatsTitle => 'Today';

  @override
  String get statsGatesAttempted => 'Gates attempted';

  @override
  String get statsGatesPassed => 'Gates passed';

  @override
  String get statsFomoResets => 'FOMO resets';

  @override
  String get statsTradesAfterReset => 'Trades after reset';

  @override
  String get statsTopEmotion => 'Top emotion';

  @override
  String get statsTopTrigger => 'Top trigger';

  @override
  String get statsNoData => 'Not enough data';

  @override
  String get patternProgressTitle => 'Pattern engine warm-up';

  @override
  String patternProgressBody(int current, int target) {
    return '$current/$target data points collected this week.';
  }

  @override
  String get patternProgressHint =>
      'Once you collect 7+ data points, weekly pattern review becomes worth reading.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSubtitle =>
      'Tune the reminder rhythm and cooldown length without breaking privacy.';

  @override
  String get settingsNotificationsTitle => 'Notifications';

  @override
  String get settingsNotificationsBody =>
      'Use daily reminders and later follow-up prompts.';

  @override
  String get settingsReminderTimeTitle => 'Reminder time';

  @override
  String get settingsNoReminder => 'No reminder scheduled';

  @override
  String get settingsCooldownTitle => 'Cooldown duration';

  @override
  String get settingsCooldownBody =>
      'Default is 1 minute. You can extend it to 5 minutes if you need more friction.';

  @override
  String get settingsQuietHoursHint =>
      'Notifications are limited to 07:00-23:00 local time.';

  @override
  String get settingsDataTitle => 'Your data';

  @override
  String get settingsExportTitle => 'Export data';

  @override
  String get settingsExportBody =>
      'Create a JSON export of your local logs and sessions.';

  @override
  String get settingsExportShareText => 'Trading Discipline export';

  @override
  String get settingsExportSuccess => 'Export file prepared.';

  @override
  String get settingsDeleteTitle => 'Delete all local data';

  @override
  String get settingsDeleteBody =>
      'Wipe sessions, logs, reminders, and local backups from this device.';

  @override
  String get settingsDeleteConfirmTitle => 'Delete all local data?';

  @override
  String get settingsDeleteConfirmBody =>
      'This action cannot be undone. The app will reset to first-launch state.';

  @override
  String get settingsDeleteConfirmAction => 'Delete everything';

  @override
  String get settingsDeleteSuccess => 'All local data was deleted.';

  @override
  String get settingsLegalTitle => 'Legal disclaimer';

  @override
  String get settingsLegalBody =>
      'Trading Discipline is a behavioral support tool. It does not recommend assets, entries, exits, leverage, or position sizes.';

  @override
  String cooldownMinutes(int minutes) {
    return '$minutes minute(s)';
  }
}
