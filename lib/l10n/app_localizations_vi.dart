// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get commonAppTitle => 'Lập kế hoạch học tập';

  @override
  String get commonCancel => 'Hủy';

  @override
  String get commonDelete => 'Xóa';

  @override
  String get commonSave => 'Lưu';

  @override
  String get commonUpdate => 'Cập nhật';

  @override
  String get commonLanguage => 'Ngôn ngữ';

  @override
  String get commonEnglish => 'Tiếng Anh';

  @override
  String get commonVietnamese => 'Tiếng Việt';

  @override
  String get taskAddTitle => 'Thêm công việc';

  @override
  String get taskEditTitle => 'Sửa công việc';

  @override
  String get taskFieldTitle => 'Tiêu đề';

  @override
  String get taskFieldNote => 'Mô tả';

  @override
  String get taskFieldSubject => 'Môn học';

  @override
  String get taskFieldDate => 'Ngày';

  @override
  String get taskFieldStartTime => 'Giờ bắt đầu';

  @override
  String get taskFieldDuration => 'Thời lượng (phút)';

  @override
  String get taskFieldPriority => 'Độ ưu tiên';

  @override
  String get taskPriorityLow => 'Thấp';

  @override
  String get taskPriorityMedium => 'Trung bình';

  @override
  String get taskPriorityHigh => 'Cao';

  @override
  String get taskTitleRequired => 'Tiêu đề không được để trống';

  @override
  String get taskTimeConflictError =>
      'Khoảng thời gian này bị trùng với task khác. Vui lòng chọn giờ khác.';

  @override
  String get taskDeleteConfirmTitle => 'Xóa công việc?';

  @override
  String get taskDeleteConfirmContent => 'Hành động này không thể hoàn tác.';

  @override
  String get homeSearchHint => 'Tìm theo tiêu đề, mô tả, môn học hoặc thẻ';

  @override
  String get homeSortByLabel => 'Sắp xếp theo';

  @override
  String get homeSortByTime => 'Thời gian';

  @override
  String get homeSortByPriority => 'Độ ưu tiên';

  @override
  String get homeSortByCreatedAt => 'Ngày tạo';

  @override
  String get homeTodayClassTitle => 'Lịch học hôm nay';

  @override
  String get homeUpcomingTitle => 'Sắp diễn ra';

  @override
  String get homeTimelineTitle => 'Dòng thời gian';

  @override
  String get homeNoClassToday => 'Chưa có lịch học cho ngày này';

  @override
  String get homeNoTasks => 'Không tìm thấy công việc';

  @override
  String get notificationTitle => 'Study Planner';

  @override
  String notificationTask(Object task) {
    return 'Công việc: $task';
  }

  @override
  String notificationStartTime(Object time) {
    return 'Bắt đầu lúc: $time';
  }

  @override
  String get notificationReminder => 'Nhắc trước 30 phút';

  @override
  String notificationSubject(Object subject) {
    return 'Môn học: $subject';
  }

  @override
  String notificationNote(Object note) {
    return 'Ghi chú: $note';
  }

  @override
  String get statsTitle => 'Thống kê';

  @override
  String get statsToday => 'Hôm nay';

  @override
  String get statsThisWeek => 'Tuần này';

  @override
  String get statsDone => 'Hoàn thành';

  @override
  String get statsPending => 'Chưa xong';

  @override
  String get statsStudyTime => 'Thời lượng học';

  @override
  String get statsTopSubjects => 'Môn học nổi bật (tuần này)';

  @override
  String get statsNoSubjectData => 'Chưa có dữ liệu môn học';

  @override
  String get statsMinuteShort => 'phút';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get settingsLanguageLabel => 'Ngôn ngữ ứng dụng';

  @override
  String get settingsOpenAbout => 'Giới thiệu';

  @override
  String get settingsResetData => 'Đặt lại toàn bộ dữ liệu';

  @override
  String get settingsResetConfirmTitle => 'Đặt lại toàn bộ dữ liệu?';

  @override
  String get settingsResetConfirmContent =>
      'Hành động này sẽ xóa toàn bộ công việc đã lưu trên thiết bị.';

  @override
  String get settingsResetSuccess => 'Đã đặt lại toàn bộ dữ liệu.';

  @override
  String get aboutTitle => 'Giới thiệu';

  @override
  String get aboutGroupLabel => 'Nhóm';

  @override
  String get aboutGroupValue => 'Nhóm 4';

  @override
  String get aboutMembersLabel => 'Thành viên';

  @override
  String get aboutMembersValue =>
      'Đỗ Quỳnh Chi - 23010618\nĐỗ Vân Khánh - 23013929\nBùi Văn Khoa - 23012842';

  @override
  String get aboutVersionLabel => 'Phiên bản';

  @override
  String get aboutVersionValue => '1.0.0';

  @override
  String get aboutGithubLabel => 'GitHub';

  @override
  String get aboutGithubValue => 'https://github.com/quynchi16/LTTBDD_nhom4_study_planner';

  @override
  String get aboutDescriptionLabel => 'Mô tả dự án';

  @override
  String get aboutDescriptionValue =>
      'Study Planner là ứng dụng Flutter giúp sinh viên quản lý lịch học và nhiệm vụ học tập một cách hiệu quả. Ứng dụng hoạt động hoàn toàn offline, hỗ trợ tạo và theo dõi task, sắp xếp và tìm kiếm công việc, xem lịch theo ngày/tuần, thống kê tiến độ học tập và chuyển đổi ngôn ngữ Anh – Việt. Dữ liệu được lưu trữ cục bộ trên thiết bị bằng shared_preferences kết hợp JSON serialization, với Provider được sử dụng để quản lý trạng thái.';
}
