import 'package:freezed_annotation/freezed_annotation.dart';

part 'agency.freezed.dart';
part 'agency.g.dart';

@freezed
class Agency with _$Agency {
  const factory Agency({
    required String id,
    required String name,
    required String slug,
    String? logoUrl,
    String? websiteUrl,
    required String description,
    int? foundedYear,
    @Default([]) List<String> countries,
    @Default([]) List<String> pros,
    @Default([]) List<String> cons,
    @Default(0.0) double avgRating,
    @Default(0) int reviewCount,
    @Default(true) bool isActive,
  }) = _Agency;

  factory Agency.fromJson(Map<String, dynamic> json) => _$AgencyFromJson(json);
}
