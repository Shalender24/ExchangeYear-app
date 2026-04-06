import 'agency_repository.dart';
import '../models/agency.dart';

class MockAgencyRepository implements AgencyRepository {
  final List<Agency> _mockAgencies = [
    const Agency(
      id: '1',
      name: 'AFS Intercultural Programs',
      slug: 'afs',
      description: 'One of the oldest and most respected exchange organizations globally, focused on peace and intercultural understanding.',
      countries: ['USA', 'Germany', 'Japan', 'Brazil', 'Italy'],
      pros: ['Global network', 'Strong support', 'Academic focus'],
      cons: ['Expensive', 'Competitive'],
      avgRating: 4.8,
      reviewCount: 156,
      logoUrl: 'https://placeholder.com/afs-logo.png',
    ),
    const Agency(
      id: '2',
      name: 'EF Education First',
      slug: 'ef',
      description: 'World-renowned for language travel and high school exchange programs with high-quality host matching.',
      countries: ['USA', 'UK', 'France', 'Spain', 'Germany'],
      pros: ['Language immersion', 'Modern facilities', 'Large community'],
      cons: ['Sales-heavy', 'Variable local support'],
      avgRating: 4.5,
      reviewCount: 210,
      logoUrl: 'https://placeholder.com/ef-logo.png',
    ),
  ];

  @override
  Future<List<Agency>> getAgencies() async {
    await Future.delayed(const Duration(milliseconds: 800)); // Simulate network latency
    return _mockAgencies;
  }

  @override
  Future<Agency> getAgencyById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockAgencies.firstWhere((a) => a.id == id);
  }

  @override
  Future<Agency> getAgencyBySlug(String slug) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockAgencies.firstWhere((a) => a.slug == slug);
  }
}
