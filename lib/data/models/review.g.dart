// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReviewImpl _$$ReviewImplFromJson(Map<String, dynamic> json) => _$ReviewImpl(
      id: json['id'] as String,
      agencyId: json['agencyId'] as String,
      userId: json['userId'] as String,
      rating: (json['rating'] as num).toInt(),
      body: json['body'] as String,
      reviewerRole: json['reviewerRole'] as String,
      reviewerCountry: json['reviewerCountry'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$ReviewImplToJson(_$ReviewImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'agencyId': instance.agencyId,
      'userId': instance.userId,
      'rating': instance.rating,
      'body': instance.body,
      'reviewerRole': instance.reviewerRole,
      'reviewerCountry': instance.reviewerCountry,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
