import '/flutter_flow/flutter_flow_util.dart';
import 'welcome_widget.dart' show WelcomeWidget;
import 'package:flutter/material.dart';

class WelcomeModel extends FlutterFlowModel<WelcomeWidget> {
  // State fields for the Dashboard.
  FocusNode? searchFocusNode;
  TextEditingController? searchTextController;

  // Filters
  String selectedStatus = 'Todas'; // 'Todas', 'Fijadas', 'Favoritas', 'Archivadas'
  String selectedCategory = 'Todas'; // 'Todas', 'General', 'Matemáticas', etc.

  // Weather API states
  bool isWeatherLoading = false;
  bool isWeatherError = false;
  Map<String, dynamic>? weatherData;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    searchFocusNode?.dispose();
    searchTextController?.dispose();
  }
}
