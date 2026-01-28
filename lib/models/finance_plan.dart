import 'dart:convert';

class FinancePlan {
  // Entradas
  final double monthlyRevenue;
  final double monthlyCosts;

  // Metas e investimentos
  final double goalAmount; // meta para montar o espaço
  final int stagePercent; // 10 / 15 / 20 (antes de ir pro 70/30)
  final double selicSplit; // 0.70
  final double ipcaSplit; // 0.30

  // Histórico simples (meses)
  final List<double> investedHistory;

  const FinancePlan({
    required this.monthlyRevenue,
    required this.monthlyCosts,
    required this.goalAmount,
    required this.stagePercent,
    required this.selicSplit,
    required this.ipcaSplit,
    required this.investedHistory,
  });

  double get monthlyProfit => (monthlyRevenue - monthlyCosts).clamp(0, double.infinity);

  double get monthlyInvestment => monthlyProfit * (stagePercent / 100.0);

  double get totalInvested => investedHistory.fold(0.0, (a, b) => a + b);

  FinancePlan copyWith({
    double? monthlyRevenue,
    double? monthlyCosts,
    double? goalAmount,
    int? stagePercent,
    double? selicSplit,
    double? ipcaSplit,
    List<double>? investedHistory,
  }) {
    return FinancePlan(
      monthlyRevenue: monthlyRevenue ?? this.monthlyRevenue,
      monthlyCosts: monthlyCosts ?? this.monthlyCosts,
      goalAmount: goalAmount ?? this.goalAmount,
      stagePercent: stagePercent ?? this.stagePercent,
      selicSplit: selicSplit ?? this.selicSplit,
      ipcaSplit: ipcaSplit ?? this.ipcaSplit,
      investedHistory: investedHistory ?? this.investedHistory,
    );
  }

  Map<String, dynamic> toMap() => {
        'monthlyRevenue': monthlyRevenue,
        'monthlyCosts': monthlyCosts,
        'goalAmount': goalAmount,
        'stagePercent': stagePercent,
        'selicSplit': selicSplit,
        'ipcaSplit': ipcaSplit,
        'investedHistory': investedHistory,
      };

  static FinancePlan fromMap(Map<String, dynamic> map) => FinancePlan(
        monthlyRevenue: (map['monthlyRevenue'] as num).toDouble(),
        monthlyCosts: (map['monthlyCosts'] as num).toDouble(),
        goalAmount: (map['goalAmount'] as num).toDouble(),
        stagePercent: (map['stagePercent'] as num).toInt(),
        selicSplit: (map['selicSplit'] as num).toDouble(),
        ipcaSplit: (map['ipcaSplit'] as num).toDouble(),
        investedHistory: (map['investedHistory'] as List).map((e) => (e as num).toDouble()).toList(),
      );

  String toJson() => jsonEncode(toMap());
  static FinancePlan fromJson(String raw) => fromMap(jsonDecode(raw) as Map<String, dynamic>);

  static FinancePlan initial() => const FinancePlan(
        monthlyRevenue: 9000,
        monthlyCosts: 3500,
        goalAmount: 80000,
        stagePercent: 10,
        selicSplit: 0.70,
        ipcaSplit: 0.30,
        investedHistory: [],
      );
}
