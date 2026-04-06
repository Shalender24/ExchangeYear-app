import '../models/agency.dart';

abstract class AgencyRepository {
  Future<List<Agency>> getAgencies();
  Future<Agency> getAgencyById(String id);
  Future<Agency> getAgencyBySlug(String slug);
}
