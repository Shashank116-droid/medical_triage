import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../data/api/api_service.dart';
import '../data/api/mock_interceptor.dart';
import '../data/models/triage_response.dart';
import '../data/repository/triage_repository.dart';

class TriageProvider extends ChangeNotifier {
  TriageResponse? _triageData;
  bool _isLoading = false;
  String? _errorMessage;

  TriageResponse? get triageData => _triageData;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  final TriageRepository _repository;

  TriageProvider()
    : _repository = TriageRepository(
        ApiService(Dio()..interceptors.add(MockInterceptor())),
      );

  Future<void> fetchTriageData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _triageData = await _repository.getTriageData();
    } catch (e) {
      _errorMessage = "Failed to load triage data: ${e.toString()}";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
