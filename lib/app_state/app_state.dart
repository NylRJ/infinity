import 'package:flutter/foundation.dart';

import '../models/booking.dart';
import '../models/finance_plan.dart';
import '../models/marketing_plan.dart';
import '../repositories/local_repository.dart';

class AppState extends ChangeNotifier {
  final LocalRepository _repo = LocalRepository();

  List<Booking> _bookings = [];

  List<Booking> get bookings => List.unmodifiable(_bookings);
  FinancePlan finance = FinancePlan.initial();
  MarketingPlan marketing = MarketingPlan.initial();

  bool _ready = false;
  bool get ready => _ready;

  Future<void> init() async {
    await _repo.init();
    _bookings = await _repo.loadBookings();
    finance = await _repo.loadFinancePlan() ?? FinancePlan.initial();
    marketing = await _repo.loadMarketingPlan() ?? MarketingPlan.initial();
    _ready = true;
    notifyListeners();
  }

  Future<void> addBooking(Booking booking) async {
    _bookings = [booking, ..._bookings];
    await _repo.saveBookings(_bookings);
    notifyListeners();
  }

  Future<void> updateBooking(Booking updated) async {
    _bookings = _bookings.map((b) => b.id == updated.id ? updated : b).toList();
    await _repo.saveBookings(_bookings);
    notifyListeners();
  }

  Future<void> saveFinance(FinancePlan plan) async {
    finance = plan;
    await _repo.saveFinancePlan(plan);
    notifyListeners();
  }

  Future<void> saveMarketing(MarketingPlan plan) async {
    marketing = plan;
    await _repo.saveMarketingPlan(plan);
    notifyListeners();
  }
}
