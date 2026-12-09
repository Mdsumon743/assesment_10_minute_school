import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

enum NoticeCategory {
  classes('category_classes'),
  exams('category_exams'),
  general('category_general');

  const NoticeCategory(this.translationKey);

  final String translationKey;

  static NoticeCategory fromRaw(String raw) {
    return switch (raw.trim().toLowerCase()) {
      'classes' => NoticeCategory.classes,
      'exams' => NoticeCategory.exams,
      _ => NoticeCategory.general,
    };
  }
}

enum NoticeFilter {
  all('filter_all'),
  unread('filter_unread'),
  exams('category_exams'),
  classes('category_classes'),
  general('category_general');

  const NoticeFilter(this.translationKey);

  final String translationKey;

  NoticeCategory? get matchingCategory => switch (this) {
    NoticeFilter.exams => NoticeCategory.exams,
    NoticeFilter.classes => NoticeCategory.classes,
    NoticeFilter.general => NoticeCategory.general,
    NoticeFilter.all || NoticeFilter.unread => null,
  };
}

@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? attachmentUrl,
  }) = _Notice;

  String localizedTitle(String languageCode) =>
      languageCode == 'bn' ? titleBn : titleEn;

  String localizedBody(String languageCode) =>
      languageCode == 'bn' ? bodyBn : bodyEn;

  bool get hasAttachment =>
      attachmentUrl != null && attachmentUrl!.trim().isNotEmpty;
}
