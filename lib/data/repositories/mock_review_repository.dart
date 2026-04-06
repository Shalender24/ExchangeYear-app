import 'review_repository.dart';
import '../models/review.dart';

class MockReviewRepository implements ReviewRepository {
  final List<Review> _mockReviews = [
    Review(
      id: 'r1',
      agencyId: '1', // AFS
      userId: 'u1',
      rating: 5,
      body: 'Amazing experience! AFS is the best for high school students. The host family induction was very thorough and the local coordinators were always available.',
      reviewerRole: 'former',
      reviewerCountry: 'Germany',
      createdAt: DateTime.now().subtract(const Duration(days: 45)),
    ),
    Review(
      id: 'r2',
      agencyId: '1',
      userId: 'u2',
      rating: 4,
      body: 'Great support, but slightly more expensive than others. The orientation camp in NYC was the highlight of my trip!',
      reviewerRole: 'current',
      reviewerCountry: 'USA',
      createdAt: DateTime.now().subtract(const Duration(days: 12)),
    ),
    Review(
      id: 'r3',
      agencyId: '2', // EF
      userId: 'u3',
      rating: 5,
      body: 'EF made the language barrier so much easier to handle. Their preparatory courses are top-notch.',
      reviewerRole: 'former',
      reviewerCountry: 'Spain',
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  @override
  Future<List<Review>> getReviewsForAgency(String agencyId) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _mockReviews.where((r) => r.agencyId == agencyId).toList();
  }

  @override
  Future<Review> submitReview(String agencyId, {required int rating, required String body}) async {
    await Future.delayed(const Duration(seconds: 1));
    return Review(
      id: 'rnew-${DateTime.now().millisecond}',
      agencyId: agencyId,
      userId: 'u-current-user',
      rating: rating,
      body: body,
      reviewerRole: 'current',
      reviewerCountry: 'Target Country',
      createdAt: DateTime.now(),
    );
  }
}
