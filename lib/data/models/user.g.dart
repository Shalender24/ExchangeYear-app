// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      role: json['role'] as String? ?? 'aspiring',
      verificationStatus:
          json['verificationStatus'] as String? ?? 'not_required',
      avatarUrl: json['avatarUrl'] as String?,
      bio: json['bio'] as String?,
      homeCountry: json['homeCountry'] as String?,
      destinationCountry: json['destinationCountry'] as String?,
      agencyId: json['agencyId'] as String?,
      exchangeYear: (json['exchangeYear'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'role': instance.role,
      'verificationStatus': instance.verificationStatus,
      'avatarUrl': instance.avatarUrl,
      'bio': instance.bio,
      'homeCountry': instance.homeCountry,
      'destinationCountry': instance.destinationCountry,
      'agencyId': instance.agencyId,
      'exchangeYear': instance.exchangeYear,
    };
