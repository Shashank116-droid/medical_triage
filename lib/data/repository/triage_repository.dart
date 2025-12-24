import '../api/api_service.dart';
import '../models/triage_response.dart';

class TriageRepository {
  final ApiService _apiService;

  TriageRepository(this._apiService);

  Future<TriageResponse> getTriageData() async {
    return _apiService.getTriageData();
  }
}
