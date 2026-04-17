import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/agency_repository.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/review_repository.dart';
import '../../data/repositories/mock_agency_repository.dart';
import '../../data/repositories/mock_review_repository.dart';
import '../../data/repositories/dio_auth_repository.dart';
import 'dio_provider.dart';

part 'repository_providers.g.dart';

@riverpod
AgencyRepository agencyRepository(AgencyRepositoryRef ref) {
  return MockAgencyRepository();
}

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  final dio = ref.watch(dioProvider);
  final storage = ref.watch(secureStorageProvider);
  return DioAuthRepository(dio, storage);
}

@riverpod
ReviewRepository reviewRepository(ReviewRepositoryRef ref) {
  return MockReviewRepository();
}
