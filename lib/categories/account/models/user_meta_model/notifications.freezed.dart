// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notifications.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

Notifications _$NotificationsFromJson(Map<String, dynamic> json) {
  return _Notifications.fromJson(json);
}

/// @nodoc
mixin _$Notifications {
  bool get transactions => throw _privateConstructorUsedError;
  bool get cashbackAndRewards => throw _privateConstructorUsedError;
  bool get newsAndUpdates => throw _privateConstructorUsedError;
  bool get scheduledPayments => throw _privateConstructorUsedError;
  bool get emailStatements => throw _privateConstructorUsedError;
  bool get coins => throw _privateConstructorUsedError;
  bool get communityEvents => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NotificationsCopyWith<Notifications> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationsCopyWith<$Res> {
  factory $NotificationsCopyWith(
          Notifications value, $Res Function(Notifications) then) =
      _$NotificationsCopyWithImpl<$Res, Notifications>;
  @useResult
  $Res call(
      {bool transactions,
      bool cashbackAndRewards,
      bool newsAndUpdates,
      bool scheduledPayments,
      bool emailStatements,
      bool coins,
      bool communityEvents});
}

/// @nodoc
class _$NotificationsCopyWithImpl<$Res, $Val extends Notifications>
    implements $NotificationsCopyWith<$Res> {
  _$NotificationsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transactions = null,
    Object? cashbackAndRewards = null,
    Object? newsAndUpdates = null,
    Object? scheduledPayments = null,
    Object? emailStatements = null,
    Object? coins = null,
    Object? communityEvents = null,
  }) {
    return _then(_value.copyWith(
      transactions: null == transactions
          ? _value.transactions
          : transactions // ignore: cast_nullable_to_non_nullable
              as bool,
      cashbackAndRewards: null == cashbackAndRewards
          ? _value.cashbackAndRewards
          : cashbackAndRewards // ignore: cast_nullable_to_non_nullable
              as bool,
      newsAndUpdates: null == newsAndUpdates
          ? _value.newsAndUpdates
          : newsAndUpdates // ignore: cast_nullable_to_non_nullable
              as bool,
      scheduledPayments: null == scheduledPayments
          ? _value.scheduledPayments
          : scheduledPayments // ignore: cast_nullable_to_non_nullable
              as bool,
      emailStatements: null == emailStatements
          ? _value.emailStatements
          : emailStatements // ignore: cast_nullable_to_non_nullable
              as bool,
      coins: null == coins
          ? _value.coins
          : coins // ignore: cast_nullable_to_non_nullable
              as bool,
      communityEvents: null == communityEvents
          ? _value.communityEvents
          : communityEvents // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_NotificationsCopyWith<$Res>
    implements $NotificationsCopyWith<$Res> {
  factory _$$_NotificationsCopyWith(
          _$_Notifications value, $Res Function(_$_Notifications) then) =
      __$$_NotificationsCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool transactions,
      bool cashbackAndRewards,
      bool newsAndUpdates,
      bool scheduledPayments,
      bool emailStatements,
      bool coins,
      bool communityEvents});
}

/// @nodoc
class __$$_NotificationsCopyWithImpl<$Res>
    extends _$NotificationsCopyWithImpl<$Res, _$_Notifications>
    implements _$$_NotificationsCopyWith<$Res> {
  __$$_NotificationsCopyWithImpl(
      _$_Notifications _value, $Res Function(_$_Notifications) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transactions = null,
    Object? cashbackAndRewards = null,
    Object? newsAndUpdates = null,
    Object? scheduledPayments = null,
    Object? emailStatements = null,
    Object? coins = null,
    Object? communityEvents = null,
  }) {
    return _then(_$_Notifications(
      transactions: null == transactions
          ? _value.transactions
          : transactions // ignore: cast_nullable_to_non_nullable
              as bool,
      cashbackAndRewards: null == cashbackAndRewards
          ? _value.cashbackAndRewards
          : cashbackAndRewards // ignore: cast_nullable_to_non_nullable
              as bool,
      newsAndUpdates: null == newsAndUpdates
          ? _value.newsAndUpdates
          : newsAndUpdates // ignore: cast_nullable_to_non_nullable
              as bool,
      scheduledPayments: null == scheduledPayments
          ? _value.scheduledPayments
          : scheduledPayments // ignore: cast_nullable_to_non_nullable
              as bool,
      emailStatements: null == emailStatements
          ? _value.emailStatements
          : emailStatements // ignore: cast_nullable_to_non_nullable
              as bool,
      coins: null == coins
          ? _value.coins
          : coins // ignore: cast_nullable_to_non_nullable
              as bool,
      communityEvents: null == communityEvents
          ? _value.communityEvents
          : communityEvents // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_Notifications implements _Notifications {
  _$_Notifications(
      {this.transactions = false,
      this.cashbackAndRewards = false,
      this.newsAndUpdates = false,
      this.scheduledPayments = false,
      this.emailStatements = false,
      this.coins = false,
      this.communityEvents = false});

  factory _$_Notifications.fromJson(Map<String, dynamic> json) =>
      _$$_NotificationsFromJson(json);

  @override
  @JsonKey()
  final bool transactions;
  @override
  @JsonKey()
  final bool cashbackAndRewards;
  @override
  @JsonKey()
  final bool newsAndUpdates;
  @override
  @JsonKey()
  final bool scheduledPayments;
  @override
  @JsonKey()
  final bool emailStatements;
  @override
  @JsonKey()
  final bool coins;
  @override
  @JsonKey()
  final bool communityEvents;

  @override
  String toString() {
    return 'Notifications(transactions: $transactions, cashbackAndRewards: $cashbackAndRewards, newsAndUpdates: $newsAndUpdates, scheduledPayments: $scheduledPayments, emailStatements: $emailStatements, coins: $coins, communityEvents: $communityEvents)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Notifications &&
            (identical(other.transactions, transactions) ||
                other.transactions == transactions) &&
            (identical(other.cashbackAndRewards, cashbackAndRewards) ||
                other.cashbackAndRewards == cashbackAndRewards) &&
            (identical(other.newsAndUpdates, newsAndUpdates) ||
                other.newsAndUpdates == newsAndUpdates) &&
            (identical(other.scheduledPayments, scheduledPayments) ||
                other.scheduledPayments == scheduledPayments) &&
            (identical(other.emailStatements, emailStatements) ||
                other.emailStatements == emailStatements) &&
            (identical(other.coins, coins) || other.coins == coins) &&
            (identical(other.communityEvents, communityEvents) ||
                other.communityEvents == communityEvents));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      transactions,
      cashbackAndRewards,
      newsAndUpdates,
      scheduledPayments,
      emailStatements,
      coins,
      communityEvents);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_NotificationsCopyWith<_$_Notifications> get copyWith =>
      __$$_NotificationsCopyWithImpl<_$_Notifications>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_NotificationsToJson(
      this,
    );
  }
}

abstract class _Notifications implements Notifications {
  factory _Notifications(
      {final bool transactions,
      final bool cashbackAndRewards,
      final bool newsAndUpdates,
      final bool scheduledPayments,
      final bool emailStatements,
      final bool coins,
      final bool communityEvents}) = _$_Notifications;

  factory _Notifications.fromJson(Map<String, dynamic> json) =
      _$_Notifications.fromJson;

  @override
  bool get transactions;
  @override
  bool get cashbackAndRewards;
  @override
  bool get newsAndUpdates;
  @override
  bool get scheduledPayments;
  @override
  bool get emailStatements;
  @override
  bool get coins;
  @override
  bool get communityEvents;
  @override
  @JsonKey(ignore: true)
  _$$_NotificationsCopyWith<_$_Notifications> get copyWith =>
      throw _privateConstructorUsedError;
}
