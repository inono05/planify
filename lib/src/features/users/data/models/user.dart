import 'package:json_annotation/json_annotation.dart';
import 'package:planify/src/features/users/domain/entities/user_entity.dart';

part 'user.g.dart';

@JsonSerializable()
class User extends UserEntity {
  User({
    required super.id,
    required super.name,
    required super.username,
    required super.email,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
}
