import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class User with _$User {
  const factory User({
    required String id,
    required String name,
    required String email,
    @Default('aspiring') String role,
    @Default('not_required') String verificationStatus,
    String? avatarUrl,
    String? bio,
    String? homeCountry,
    String? destinationCountry,
    String? agencyId,
    int? exchangeYear,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
