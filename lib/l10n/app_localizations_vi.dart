// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Trading Discipline';

  @override
  String get navHome => 'Trang chủ';

  @override
  String get navPatterns => 'Mẫu';

  @override
  String get navLog => 'Nhật ký';

  @override
  String get navSettings => 'Cài đặt';

  @override
  String get homeEyebrow => 'Circuit breaker cho trader';

  @override
  String get homeTitle => 'Giữ kỷ luật trước khi bấm Buy.';

  @override
  String homeSubtitle(int count) {
    return '$count ngày liên tiếp không trade bốc đồng.';
  }

  @override
  String get homeBlockedTrades => 'Lệnh bị chặn';

  @override
  String get homeResetCount => 'FOMO Reset';

  @override
  String get homeStreak => 'Streak';

  @override
  String get followUpGateTitle => 'Theo dõi sau Gate';

  @override
  String get followUpResetTitle => 'Theo dõi sau Reset';

  @override
  String get followUpGateQuestion => 'Sau Gate vừa rồi, bạn có vào lệnh không?';

  @override
  String get followUpResetQuestion =>
      'Sau FOMO Reset vừa rồi, bạn vẫn vào lệnh chứ?';

  @override
  String get answerNo => 'Không';

  @override
  String get answerYes => 'Có';

  @override
  String get followUpSaved => 'Đã lưu câu trả lời.';

  @override
  String get followUpNotificationTitle => 'Nhắc nhở kỷ luật';

  @override
  String get followUpGateNotificationBody =>
      'Check nhanh: sau Gate vừa rồi bạn có vào lệnh không?';

  @override
  String get followUpResetNotificationBody =>
      'Check nhanh: sau khi Reset xong bạn vẫn vào lệnh chứ?';

  @override
  String get gateCardTitle => 'Pre-Trade Gate';

  @override
  String get gateCardHint =>
      'Mở Gate trước mọi lệnh để buộc bản thân dừng lại một nhịp thật sự.';

  @override
  String get gateOpenButton => 'Mở Gate';

  @override
  String get gateTitle => 'Pre-Trade Gate';

  @override
  String get gateSubtitle =>
      'Cả 5 điều kiện phải đúng trước khi bạn cho phép mình vào lệnh.';

  @override
  String get gateStopLoss => 'Tôi có stop-loss rõ ràng.';

  @override
  String get gateRiskReward => 'Risk/reward tối thiểu là 1:2.';

  @override
  String get gateNotRevenge => 'Đây KHÔNG phải revenge trade.';

  @override
  String get gateWaitedSetup => 'Tôi đã đợi setup và không chase.';

  @override
  String get gateAcceptLoss => 'Tôi chấp nhận mất số tiền này.';

  @override
  String gateProgress(int count) {
    return 'Đã hoàn thành $count/5 điều kiện.';
  }

  @override
  String get gateUnlockButton => 'Mở khoá Gate';

  @override
  String get gateDismissButton => 'Bỏ qua nhưng phải trung thực';

  @override
  String get gateUnlockedMessage =>
      'Gate đã mở. Giữ nguyên kỷ luật khi vào lệnh.';

  @override
  String get gateDismissedMessage =>
      'Đã bỏ qua Gate. App sẽ nhắc bạn follow-up sau.';

  @override
  String get resetHeroTitle => 'FOMO Reset';

  @override
  String get resetHeroBody =>
      'Hít thở, viết ra xung động, rồi chờ cooldown trước khi hành động.';

  @override
  String get resetHeroButton => 'Tôi đang FOMO';

  @override
  String get resetTitle => 'FOMO Reset';

  @override
  String get resetSubtitle =>
      'Làm chậm cơn xung động trước khi nó biến thành một lệnh tệ.';

  @override
  String get resetRestored => 'Đã khôi phục phiên Reset khi bạn quay lại app.';

  @override
  String get resetIntroBody =>
      'Bắt đầu 1 phút hít thở, sau đó trả lời 3 câu hỏi cưỡng bức trước khi cooldown chạy.';

  @override
  String get resetStartButton => 'Bắt đầu hít thở';

  @override
  String resetQuestionCounter(int current, int total) {
    return 'Câu hỏi $current/$total';
  }

  @override
  String get resetAnswerHint => 'Viết câu trả lời ngắn nhất nhưng thật nhất.';

  @override
  String get resetContinueButton => 'Tiếp tục';

  @override
  String get resetBreathingPhase => 'Hít thở';

  @override
  String get resetQuestionPhase => 'Soi lại';

  @override
  String get resetCooldownPhase => 'Cooldown';

  @override
  String get resetCompletedTitle => 'Bạn đã hoàn tất Reset.';

  @override
  String get resetCompletedBody =>
      'Rời màn hình này đi, đừng làm gì thêm một lúc, rồi trả lời follow-up khi app hỏi lại.';

  @override
  String get resetRestartButton => 'Bắt đầu lại một Reset mới';

  @override
  String get resetQuestionChasing => 'Tôi đang đuổi theo cái gì ngay lúc này?';

  @override
  String get resetQuestionInvalid => 'Điều gì sẽ khiến trade này invalid?';

  @override
  String get resetQuestionMiss =>
      'Nếu miss trade này thì thực sự có chuyện gì xảy ra?';

  @override
  String resetCooldownBody(int minutes) {
    return 'Cooldown đang chạy trong $minutes phút.';
  }

  @override
  String get resetReducedMotionHint => 'Chế độ giảm chuyển động đang bật.';

  @override
  String get onboardingTitle1 => 'Bạn mất tiền không phải vì thiếu kỹ thuật.';

  @override
  String get onboardingBody1 =>
      'Phần lớn trader mới đã biết setup. Họ vẫn thua vì cảm xúc thắng ở đúng thời điểm bấm lệnh.';

  @override
  String get onboardingTitle2 => 'Gate chặn lệnh bốc đồng trước khi nó xảy ra.';

  @override
  String get onboardingBody2 =>
      'Bạn dừng lại, trả lời thật, và để lại dữ liệu thay vì tin vào ý chí nhất thời.';

  @override
  String get onboardingTitle3 => 'Chọn giờ bạn hay trade.';

  @override
  String get onboardingBody3 =>
      'Một nhắc nhở riêng tư sẽ tới trước khung giờ rủi ro để vòng kỷ luật bắt đầu sớm hơn.';

  @override
  String get onboardingTimeLabel => 'Giờ nhắc mỗi ngày';

  @override
  String get onboardingNotificationsTitle => 'Bật nhắc nhở';

  @override
  String get onboardingNotificationsBody =>
      'Thông báo trên lock screen dùng nội dung chung để giữ riêng tư.';

  @override
  String get onboardingContinueButton => 'Tiếp tục';

  @override
  String get onboardingFinishButton => 'Vào app';

  @override
  String get onboardingPermissionDenied =>
      'Bạn đã từ chối quyền thông báo. Có thể bật lại sau trong Cài đặt.';

  @override
  String get onboardingDisclaimerTitle => 'Lưu ý quan trọng';

  @override
  String get onboardingDisclaimerBody =>
      'App này chỉ hỗ trợ hành vi và điều tiết cảm xúc. Nó không đưa ra lời khuyên tài chính hay tín hiệu giao dịch.';

  @override
  String get dailyReminderTitle => 'Nhắc nhở kỷ luật';

  @override
  String get dailyReminderBody =>
      'Hãy dừng lại một nhịp thật sự trước lệnh tiếp theo hôm nay.';

  @override
  String get logTitle => 'Nhật ký cảm xúc';

  @override
  String get logSubtitle =>
      'Ghi lại cảm xúc trước khi bộ não kịp viết lại câu chuyện.';

  @override
  String get logEmotionSection => 'Bạn đang cảm thấy gì?';

  @override
  String get logTriggerSection => 'Trigger là gì?';

  @override
  String get logNoteHint => 'Ghi chú tuỳ chọn về điều bạn vừa thấy hoặc nghĩ.';

  @override
  String get logDidTrade => 'Tôi vẫn vào lệnh';

  @override
  String get logRegretSection => 'Bạn hối tiếc mức nào?';

  @override
  String get logSaveButton => 'Lưu log';

  @override
  String get logRecentSection => 'Log gần đây';

  @override
  String get logEmptyState =>
      'Chưa có emotion log nào. Bắt đầu bằng một entry thật lòng.';

  @override
  String get logSaved => 'Đã lưu emotion log.';

  @override
  String get emotionFrustrated => 'Bực bội';

  @override
  String get emotionAnxious => 'Lo lắng';

  @override
  String get emotionGreedy => 'Tham lam';

  @override
  String get emotionCalm => 'Bình tĩnh';

  @override
  String get emotionAngry => 'Tức giận';

  @override
  String get triggerTwitter => 'Twitter/X';

  @override
  String get triggerPriceAlert => 'Cảnh báo giá';

  @override
  String get triggerLoss => 'Vừa thua lệnh';

  @override
  String get triggerBoredom => 'Buồn chán';

  @override
  String get triggerNews => 'Tin tức thị trường';

  @override
  String get triggerOther => 'Khác';

  @override
  String get patternsTitle => 'Mẫu hành vi';

  @override
  String get patternsSubtitle =>
      'Phase 1 giữ phần review đơn giản nhưng đủ trung thực.';

  @override
  String get todayStatsTitle => 'Hôm nay';

  @override
  String get statsGatesAttempted => 'Số lần mở Gate';

  @override
  String get statsGatesPassed => 'Số lần qua Gate';

  @override
  String get statsFomoResets => 'Số lần Reset';

  @override
  String get statsTradesAfterReset => 'Vẫn vào lệnh sau Reset';

  @override
  String get statsTopEmotion => 'Cảm xúc nổi bật';

  @override
  String get statsTopTrigger => 'Trigger nổi bật';

  @override
  String get statsNoData => 'Chưa đủ dữ liệu';

  @override
  String get patternProgressTitle => 'Pattern engine đang warm-up';

  @override
  String patternProgressBody(int current, int target) {
    return 'Tuần này đã có $current/$target data point.';
  }

  @override
  String get patternProgressHint =>
      'Khi có từ 7 data point trở lên, weekly review mới đủ đáng tin để đọc.';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get settingsSubtitle =>
      'Tinh chỉnh nhịp nhắc nhở và thời lượng cooldown mà vẫn giữ riêng tư.';

  @override
  String get settingsNotificationsTitle => 'Thông báo';

  @override
  String get settingsNotificationsBody =>
      'Dùng cho nhắc nhở mỗi ngày và follow-up sau phiên trade.';

  @override
  String get settingsReminderTimeTitle => 'Giờ nhắc';

  @override
  String get settingsNoReminder => 'Chưa lên lịch nhắc';

  @override
  String get settingsCooldownTitle => 'Thời lượng cooldown';

  @override
  String get settingsCooldownBody =>
      'Mặc định là 1 phút. Bạn có thể tăng tối đa 5 phút nếu cần thêm ma sát.';

  @override
  String get settingsQuietHoursHint =>
      'Thông báo chỉ hoạt động từ 07:00 đến 23:00 theo giờ địa phương.';

  @override
  String get settingsDataTitle => 'Dữ liệu của bạn';

  @override
  String get settingsExportTitle => 'Xuất dữ liệu';

  @override
  String get settingsExportBody =>
      'Tạo file JSON chứa log và session đang lưu cục bộ.';

  @override
  String get settingsExportShareText => 'Bản xuất dữ liệu Trading Discipline';

  @override
  String get settingsExportSuccess => 'Đã chuẩn bị file xuất dữ liệu.';

  @override
  String get settingsDeleteTitle => 'Xoá toàn bộ dữ liệu local';

  @override
  String get settingsDeleteBody =>
      'Xoá session, log, nhắc nhở và backup local trên thiết bị này.';

  @override
  String get settingsDeleteConfirmTitle => 'Xoá toàn bộ dữ liệu local?';

  @override
  String get settingsDeleteConfirmBody =>
      'Thao tác này không thể hoàn tác. App sẽ trở về trạng thái mở lần đầu.';

  @override
  String get settingsDeleteConfirmAction => 'Xoá tất cả';

  @override
  String get settingsDeleteSuccess => 'Đã xoá toàn bộ dữ liệu local.';

  @override
  String get settingsLegalTitle => 'Tuyên bố pháp lý';

  @override
  String get settingsLegalBody =>
      'Trading Discipline là công cụ hỗ trợ hành vi. App không khuyến nghị tài sản, điểm vào lệnh, điểm thoát, đòn bẩy hay khối lượng vị thế.';

  @override
  String cooldownMinutes(int minutes) {
    return '$minutes phút';
  }
}
