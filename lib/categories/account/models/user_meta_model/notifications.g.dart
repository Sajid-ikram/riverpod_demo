// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_Notifications _$$_NotificationsFromJson(Map<String, dynamic> json) =>
    _$_Notifications(
      transactions: json['transactions'] as bool? ?? false,
      cashbackAndRewards: json['cashbackAndRewards'] as bool? ?? false,
      newsAndUpdates: json['newsAndUpdates'] as bool? ?? false,
      scheduledPayments: json['scheduledPayments'] as bool? ?? false,
      emailStatements: json['emailStatements'] as bool? ?? false,
      coins: json['coins'] as bool? ?? false,
      communityEvents: json['communityEvents'] as bool? ?? false,
    );

Map<String, dynamic> _$$_NotificationsToJson(_$_Notifications instance) =>
    <String, dynamic>{
      'transactions': instance.transactions,
      'cashbackAndRewards': instance.cashbackAndRewards,
      'newsAndUpdates': instance.newsAndUpdates,
      'scheduledPayments': instance.scheduledPayments,
      'emailStatements': instance.emailStatements,
      'coins': instance.coins,
      'communityEvents': instance.communityEvents,
    };
