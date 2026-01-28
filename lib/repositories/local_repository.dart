import 'package:shared_preferences/shared_preferences.dart';

import '../models/booking.dart';
import '../models/finance_plan.dart';
import '../models/marketing_plan.dart';

class LocalRepository {
  static const _kBookings = 'bookings_v1';
  static const _kFinance = 'finance_v1';
  static const _kMarketing = 'marketing_v1';

  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<List<Booking>> loadBookings() async {
    final raw = _prefs.getString(_kBookings);
    if (raw == null || raw.isEmpty) return [];
    return Booking.decodeList(raw);
  }

  Future<void> saveBookings(List<Booking> items) async {
    await _prefs.setString(_kBookings, Booking.encodeList(items));
  }

  Future<FinancePlan?> loadFinancePlan() async {
    final raw = _prefs.getString(_kFinance);
    if (raw == null || raw.isEmpty) return null;
    return FinancePlan.fromJson(raw);
  }

  Future<void> saveFinancePlan(FinancePlan plan) async {
    await _prefs.setString(_kFinance, plan.toJson());
  }

  Future<MarketingPlan?> loadMarketingPlan() async {
    final raw = _prefs.getString(_kMarketing);
    if (raw == null || raw.isEmpty) return null;
    return MarketingPlan.fromJson(raw);
  }

  Future<void> saveMarketingPlan(MarketingPlan plan) async {
    await _prefs.setString(_kMarketing, plan.toJson());
  }
}
