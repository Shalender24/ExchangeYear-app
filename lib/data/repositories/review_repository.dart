import '../models/review.dart';

abstract class ReviewRepository {
  Future<List<Review>> getReviewsForAgency(String agencyId);
  Future<Review> submitReview(String agencyId, {
    required int rating,
    required String body,
  });
}
