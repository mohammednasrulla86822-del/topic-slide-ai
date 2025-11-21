import 'package:flutter/material.dart';
import '../models/ppt_request_model.dart';

class PPTProvider extends ChangeNotifier {
  PPTRequestModel? _request;
  bool _isLoading = false;
  String? _error;

  PPTRequestModel? get request => _request;

  bool get isLoading => _isLoading;

  String? get error => _error;

  void setRequest(PPTRequestModel request) {
    _request = request;
    notifyListeners();
  }

// Methods to handle PPT generation and API calls can be added here
}
