import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/agency_repository.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/review_repository.dart';
import '../../data/repositories/mock_agency_repository.dart';
import '../../data/repositories/mock_auth_repository.dart';
import '../../data/repositories/mock_review_repository.dart';

part 'repository_providers.g.dart';

@riverpod
AgencyRepository agencyRepository(AgencyRepositoryRef ref) {
  return MockAgencyRepository();
}

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  return MockAuthRepository();
}

@riverpod
ReviewRepository reviewRepository(ReviewRepositoryRef ref) {
  return MockReviewRepository();
}
