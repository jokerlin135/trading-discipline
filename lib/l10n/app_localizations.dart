import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Trading Discipline'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navPatterns.
  ///
  /// In en, this message translates to:
  /// **'Patterns'**
  String get navPatterns;

  /// No description provided for @navLog.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get navLog;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @homeEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Behavioral circuit breaker'**
  String get homeEyebrow;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Stay disciplined before you tap Buy.'**
  String get homeTitle;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{count} calm day(s) in a row.'**
  String homeSubtitle(int count);

  /// No description provided for @homeBlockedTrades.
  ///
  /// In en, this message translates to:
  /// **'Blocked trades'**
  String get homeBlockedTrades;

  /// No description provided for @homeResetCount.
  ///
  /// In en, this message translates to:
  /// **'FOMO resets'**
  String get homeResetCount;

  /// No description provided for @homeStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get homeStreak;

  /// No description provided for @followUpGateTitle.
  ///
  /// In en, this message translates to:
  /// **'Gate follow-up'**
  String get followUpGateTitle;

  /// No description provided for @followUpResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset follow-up'**
  String get followUpResetTitle;

  /// No description provided for @followUpGateQuestion.
  ///
  /// In en, this message translates to:
  /// **'Did you enter a trade after that gate session?'**
  String get followUpGateQuestion;

  /// No description provided for @followUpResetQuestion.
  ///
  /// In en, this message translates to:
  /// **'Did you still enter a trade after the reset?'**
  String get followUpResetQuestion;

  /// No description provided for @answerNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get answerNo;

  /// No description provided for @answerYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get answerYes;

  /// No description provided for @followUpSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved your answer.'**
  String get followUpSaved;

  /// No description provided for @followUpNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Discipline check-in'**
  String get followUpNotificationTitle;

  /// No description provided for @followUpGateNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Quick check-in: did you take a trade after your gate?'**
  String get followUpGateNotificationBody;

  /// No description provided for @followUpResetNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Quick check-in: did you still take the trade after resetting?'**
  String get followUpResetNotificationBody;

  /// No description provided for @gateCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Pre-Trade Gate'**
  String get gateCardTitle;

  /// No description provided for @gateCardHint.
  ///
  /// In en, this message translates to:
  /// **'Open the gate before every trade to force one honest pause.'**
  String get gateCardHint;

  /// No description provided for @gateOpenButton.
  ///
  /// In en, this message translates to:
  /// **'Open the gate'**
  String get gateOpenButton;

  /// No description provided for @gateTitle.
  ///
  /// In en, this message translates to:
  /// **'Pre-Trade Gate'**
  String get gateTitle;

  /// No description provided for @gateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'All five conditions must be true before you let yourself trade.'**
  String get gateSubtitle;

  /// No description provided for @gateStopLoss.
  ///
  /// In en, this message translates to:
  /// **'I have a clear stop-loss.'**
  String get gateStopLoss;

  /// No description provided for @gateRiskReward.
  ///
  /// In en, this message translates to:
  /// **'Risk/reward is at least 1:2.'**
  String get gateRiskReward;

  /// No description provided for @gateNotRevenge.
  ///
  /// In en, this message translates to:
  /// **'This is NOT a revenge trade.'**
  String get gateNotRevenge;

  /// No description provided for @gateWaitedSetup.
  ///
  /// In en, this message translates to:
  /// **'I waited for the setup and I am not chasing.'**
  String get gateWaitedSetup;

  /// No description provided for @gateAcceptLoss.
  ///
  /// In en, this message translates to:
  /// **'I accept losing this amount.'**
  String get gateAcceptLoss;

  /// No description provided for @gateProgress.
  ///
  /// In en, this message translates to:
  /// **'Completed {count}/5 checks.'**
  String gateProgress(int count);

  /// No description provided for @gateUnlockButton.
  ///
  /// In en, this message translates to:
  /// **'Unlock gate'**
  String get gateUnlockButton;

  /// No description provided for @gateDismissButton.
  ///
  /// In en, this message translates to:
  /// **'Dismiss and stay honest'**
  String get gateDismissButton;

  /// No description provided for @gateUnlockedMessage.
  ///
  /// In en, this message translates to:
  /// **'Gate unlocked. Keep the same discipline in the trade.'**
  String get gateUnlockedMessage;

  /// No description provided for @gateDismissedMessage.
  ///
  /// In en, this message translates to:
  /// **'Gate dismissed. The follow-up check is scheduled.'**
  String get gateDismissedMessage;

  /// No description provided for @resetHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'FOMO Reset'**
  String get resetHeroTitle;

  /// No description provided for @resetHeroBody.
  ///
  /// In en, this message translates to:
  /// **'Breathe, write down the impulse, then wait for the cooldown before acting.'**
  String get resetHeroBody;

  /// No description provided for @resetHeroButton.
  ///
  /// In en, this message translates to:
  /// **'I am feeling FOMO'**
  String get resetHeroButton;

  /// No description provided for @resetTitle.
  ///
  /// In en, this message translates to:
  /// **'FOMO Reset'**
  String get resetTitle;

  /// No description provided for @resetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Slow the impulse down before it turns into a bad trade.'**
  String get resetSubtitle;

  /// No description provided for @resetRestored.
  ///
  /// In en, this message translates to:
  /// **'Restored your reset flow after coming back.'**
  String get resetRestored;

  /// No description provided for @resetIntroBody.
  ///
  /// In en, this message translates to:
  /// **'Start a one-minute breathing cycle, then answer three forcing questions before the cooldown begins.'**
  String get resetIntroBody;

  /// No description provided for @resetStartButton.
  ///
  /// In en, this message translates to:
  /// **'Start breathing'**
  String get resetStartButton;

  /// No description provided for @resetQuestionCounter.
  ///
  /// In en, this message translates to:
  /// **'Question {current}/{total}'**
  String resetQuestionCounter(int current, int total);

  /// No description provided for @resetAnswerHint.
  ///
  /// In en, this message translates to:
  /// **'Write the shortest honest answer you can.'**
  String get resetAnswerHint;

  /// No description provided for @resetContinueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get resetContinueButton;

  /// No description provided for @resetBreathingPhase.
  ///
  /// In en, this message translates to:
  /// **'Breathe'**
  String get resetBreathingPhase;

  /// No description provided for @resetQuestionPhase.
  ///
  /// In en, this message translates to:
  /// **'Reflect'**
  String get resetQuestionPhase;

  /// No description provided for @resetCooldownPhase.
  ///
  /// In en, this message translates to:
  /// **'Cooldown'**
  String get resetCooldownPhase;

  /// No description provided for @resetCompletedTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset complete.'**
  String get resetCompletedTitle;

  /// No description provided for @resetCompletedBody.
  ///
  /// In en, this message translates to:
  /// **'Leave the screen, do nothing for a moment, and answer the follow-up later.'**
  String get resetCompletedBody;

  /// No description provided for @resetRestartButton.
  ///
  /// In en, this message translates to:
  /// **'Start another reset'**
  String get resetRestartButton;

  /// No description provided for @resetQuestionChasing.
  ///
  /// In en, this message translates to:
  /// **'What exactly am I chasing right now?'**
  String get resetQuestionChasing;

  /// No description provided for @resetQuestionInvalid.
  ///
  /// In en, this message translates to:
  /// **'What would make this trade invalid?'**
  String get resetQuestionInvalid;

  /// No description provided for @resetQuestionMiss.
  ///
  /// In en, this message translates to:
  /// **'If I miss this trade, what actually happens?'**
  String get resetQuestionMiss;

  /// No description provided for @resetCooldownBody.
  ///
  /// In en, this message translates to:
  /// **'Cooldown is active for {minutes} minute(s).'**
  String resetCooldownBody(int minutes);

  /// No description provided for @resetReducedMotionHint.
  ///
  /// In en, this message translates to:
  /// **'Reduced-motion mode is on.'**
  String get resetReducedMotionHint;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'You are not losing because you lack technique.'**
  String get onboardingTitle1;

  /// No description provided for @onboardingBody1.
  ///
  /// In en, this message translates to:
  /// **'Most new traders already know the setup. They still lose when emotion wins at the exact moment of entry.'**
  String get onboardingBody1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'The gate blocks impulsive trades before execution.'**
  String get onboardingTitle2;

  /// No description provided for @onboardingBody2.
  ///
  /// In en, this message translates to:
  /// **'You slow down, answer honestly, and create a record of what happened instead of trusting willpower.'**
  String get onboardingBody2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Pick the time you usually trade.'**
  String get onboardingTitle3;

  /// No description provided for @onboardingBody3.
  ///
  /// In en, this message translates to:
  /// **'A private reminder arrives before your risky window so the discipline loop starts early.'**
  String get onboardingBody3;

  /// No description provided for @onboardingTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder time'**
  String get onboardingTimeLabel;

  /// No description provided for @onboardingNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable reminders'**
  String get onboardingNotificationsTitle;

  /// No description provided for @onboardingNotificationsBody.
  ///
  /// In en, this message translates to:
  /// **'Use generic lock-screen copy for privacy.'**
  String get onboardingNotificationsBody;

  /// No description provided for @onboardingContinueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinueButton;

  /// No description provided for @onboardingFinishButton.
  ///
  /// In en, this message translates to:
  /// **'Start the app'**
  String get onboardingFinishButton;

  /// No description provided for @onboardingPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Notification permission was denied. You can turn it on later in Settings.'**
  String get onboardingPermissionDenied;

  /// No description provided for @onboardingDisclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Important disclaimer'**
  String get onboardingDisclaimerTitle;

  /// No description provided for @onboardingDisclaimerBody.
  ///
  /// In en, this message translates to:
  /// **'This app supports behavior and emotional regulation only. It does not provide financial advice or trading signals.'**
  String get onboardingDisclaimerBody;

  /// No description provided for @dailyReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Discipline reminder'**
  String get dailyReminderTitle;

  /// No description provided for @dailyReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Take one honest pause before your next trade today.'**
  String get dailyReminderBody;

  /// No description provided for @logTitle.
  ///
  /// In en, this message translates to:
  /// **'Emotion Log'**
  String get logTitle;

  /// No description provided for @logSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Capture what you felt before the story rewrites itself.'**
  String get logSubtitle;

  /// No description provided for @logEmotionSection.
  ///
  /// In en, this message translates to:
  /// **'How are you feeling?'**
  String get logEmotionSection;

  /// No description provided for @logTriggerSection.
  ///
  /// In en, this message translates to:
  /// **'What triggered it?'**
  String get logTriggerSection;

  /// No description provided for @logNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Optional note about what you saw or thought.'**
  String get logNoteHint;

  /// No description provided for @logDidTrade.
  ///
  /// In en, this message translates to:
  /// **'I entered the trade anyway'**
  String get logDidTrade;

  /// No description provided for @logRegretSection.
  ///
  /// In en, this message translates to:
  /// **'How much do you regret it?'**
  String get logRegretSection;

  /// No description provided for @logSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save log'**
  String get logSaveButton;

  /// No description provided for @logRecentSection.
  ///
  /// In en, this message translates to:
  /// **'Recent logs'**
  String get logRecentSection;

  /// No description provided for @logEmptyState.
  ///
  /// In en, this message translates to:
  /// **'No emotion logs yet. Start with one honest entry.'**
  String get logEmptyState;

  /// No description provided for @logSaved.
  ///
  /// In en, this message translates to:
  /// **'Emotion log saved.'**
  String get logSaved;

  /// No description provided for @emotionFrustrated.
  ///
  /// In en, this message translates to:
  /// **'Frustrated'**
  String get emotionFrustrated;

  /// No description provided for @emotionAnxious.
  ///
  /// In en, this message translates to:
  /// **'Anxious'**
  String get emotionAnxious;

  /// No description provided for @emotionGreedy.
  ///
  /// In en, this message translates to:
  /// **'Greedy'**
  String get emotionGreedy;

  /// No description provided for @emotionCalm.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get emotionCalm;

  /// No description provided for @emotionAngry.
  ///
  /// In en, this message translates to:
  /// **'Angry'**
  String get emotionAngry;

  /// No description provided for @triggerTwitter.
  ///
  /// In en, this message translates to:
  /// **'Twitter/X'**
  String get triggerTwitter;

  /// No description provided for @triggerPriceAlert.
  ///
  /// In en, this message translates to:
  /// **'Price alert'**
  String get triggerPriceAlert;

  /// No description provided for @triggerLoss.
  ///
  /// In en, this message translates to:
  /// **'Recent loss'**
  String get triggerLoss;

  /// No description provided for @triggerBoredom.
  ///
  /// In en, this message translates to:
  /// **'Boredom'**
  String get triggerBoredom;

  /// No description provided for @triggerNews.
  ///
  /// In en, this message translates to:
  /// **'Market news'**
  String get triggerNews;

  /// No description provided for @triggerOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get triggerOther;

  /// No description provided for @patternsTitle.
  ///
  /// In en, this message translates to:
  /// **'Pattern Insights'**
  String get patternsTitle;

  /// No description provided for @patternsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Phase 1 keeps the review simple and brutally honest.'**
  String get patternsSubtitle;

  /// No description provided for @todayStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todayStatsTitle;

  /// No description provided for @statsGatesAttempted.
  ///
  /// In en, this message translates to:
  /// **'Gates attempted'**
  String get statsGatesAttempted;

  /// No description provided for @statsGatesPassed.
  ///
  /// In en, this message translates to:
  /// **'Gates passed'**
  String get statsGatesPassed;

  /// No description provided for @statsFomoResets.
  ///
  /// In en, this message translates to:
  /// **'FOMO resets'**
  String get statsFomoResets;

  /// No description provided for @statsTradesAfterReset.
  ///
  /// In en, this message translates to:
  /// **'Trades after reset'**
  String get statsTradesAfterReset;

  /// No description provided for @statsTopEmotion.
  ///
  /// In en, this message translates to:
  /// **'Top emotion'**
  String get statsTopEmotion;

  /// No description provided for @statsTopTrigger.
  ///
  /// In en, this message translates to:
  /// **'Top trigger'**
  String get statsTopTrigger;

  /// No description provided for @statsNoData.
  ///
  /// In en, this message translates to:
  /// **'Not enough data'**
  String get statsNoData;

  /// No description provided for @patternProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Pattern engine warm-up'**
  String get patternProgressTitle;

  /// No description provided for @patternProgressBody.
  ///
  /// In en, this message translates to:
  /// **'{current}/{target} data points collected this week.'**
  String patternProgressBody(int current, int target);

  /// No description provided for @patternProgressHint.
  ///
  /// In en, this message translates to:
  /// **'Once you collect 7+ data points, weekly pattern review becomes worth reading.'**
  String get patternProgressHint;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tune the reminder rhythm and cooldown length without breaking privacy.'**
  String get settingsSubtitle;

  /// No description provided for @settingsNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotificationsTitle;

  /// No description provided for @settingsNotificationsBody.
  ///
  /// In en, this message translates to:
  /// **'Use daily reminders and later follow-up prompts.'**
  String get settingsNotificationsBody;

  /// No description provided for @settingsReminderTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminder time'**
  String get settingsReminderTimeTitle;

  /// No description provided for @settingsNoReminder.
  ///
  /// In en, this message translates to:
  /// **'No reminder scheduled'**
  String get settingsNoReminder;

  /// No description provided for @settingsCooldownTitle.
  ///
  /// In en, this message translates to:
  /// **'Cooldown duration'**
  String get settingsCooldownTitle;

  /// No description provided for @settingsCooldownBody.
  ///
  /// In en, this message translates to:
  /// **'Default is 1 minute. You can extend it to 5 minutes if you need more friction.'**
  String get settingsCooldownBody;

  /// No description provided for @settingsQuietHoursHint.
  ///
  /// In en, this message translates to:
  /// **'Notifications are limited to 07:00-23:00 local time.'**
  String get settingsQuietHoursHint;

  /// No description provided for @settingsDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Your data'**
  String get settingsDataTitle;

  /// No description provided for @settingsExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export data'**
  String get settingsExportTitle;

  /// No description provided for @settingsExportBody.
  ///
  /// In en, this message translates to:
  /// **'Create a JSON export of your local logs and sessions.'**
  String get settingsExportBody;

  /// No description provided for @settingsExportShareText.
  ///
  /// In en, this message translates to:
  /// **'Trading Discipline export'**
  String get settingsExportShareText;

  /// No description provided for @settingsExportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Export file prepared.'**
  String get settingsExportSuccess;

  /// No description provided for @settingsDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all local data'**
  String get settingsDeleteTitle;

  /// No description provided for @settingsDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Wipe sessions, logs, reminders, and local backups from this device.'**
  String get settingsDeleteBody;

  /// No description provided for @settingsDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all local data?'**
  String get settingsDeleteConfirmTitle;

  /// No description provided for @settingsDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone. The app will reset to first-launch state.'**
  String get settingsDeleteConfirmBody;

  /// No description provided for @settingsDeleteConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get settingsDeleteConfirmAction;

  /// No description provided for @settingsDeleteSuccess.
  ///
  /// In en, this message translates to:
  /// **'All local data was deleted.'**
  String get settingsDeleteSuccess;

  /// No description provided for @settingsLegalTitle.
  ///
  /// In en, this message translates to:
  /// **'Legal disclaimer'**
  String get settingsLegalTitle;

  /// No description provided for @settingsLegalBody.
  ///
  /// In en, this message translates to:
  /// **'Trading Discipline is a behavioral support tool. It does not recommend assets, entries, exits, leverage, or position sizes.'**
  String get settingsLegalBody;

  /// No description provided for @cooldownMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minute(s)'**
  String cooldownMinutes(int minutes);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
