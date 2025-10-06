import 'package:freezed_annotation/freezed_annotation.dart';

import 'data.dart';

part 'user_meta_model.freezed.dart';
part 'user_meta_model.g.dart';

@freezed
abstract class UserMetaModel with _$UserMetaModel {
  factory UserMetaModel({
    int? status,
    String? message,
    Data? data,
  }) = _UserMetaModel;

  factory UserMetaModel.fromJson(Map<String, dynamic> json) =>
      _$UserMetaModelFromJson(json);
}
