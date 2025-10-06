import 'package:freezed_annotation/freezed_annotation.dart';

part 'notifications.freezed.dart';
part 'notifications.g.dart';

@freezed
abstract class Notifications with _$Notifications {
  factory Notifications({
    @Default(false) bool transactions,
    @Default(false) bool cashbackAndRewards,
    @Default(false) bool newsAndUpdates,
    @Default(false) bool scheduledPayments,
    @Default(false) bool emailStatements,
    @Default(false) bool coins,
    @Default(false) bool communityEvents,
  }) = _Notifications;

  factory Notifications.fromJson(Map<String, dynamic> json) =>
      _$NotificationsFromJson(json);
}
