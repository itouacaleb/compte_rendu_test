import 'package:flutter/material.dart';
import 'package:mondialgp/data/models/home_model.dart';

class HomeController with ChangeNotifier {
  final HomeModel _model = HomeModel();
  late TabController tabController;

  HomeController(TickerProvider vsync) {
    tabController = TabController(length: _model.tabs.length, vsync: vsync);
  }

  List<String> get tabs => _model.tabs;
  int get currentIndex => _model.currentIndex;

  void updateCurrentIndex(int index) {
    _model.currentIndex = index;
    notifyListeners();
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }
}
