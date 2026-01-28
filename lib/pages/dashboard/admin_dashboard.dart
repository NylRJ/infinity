import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../app_state/app_state.dart';
import '../../models/booking.dart';
import '../../models/finance_plan.dart';
import '../../models/marketing_plan.dart';
import '../../ui/widgets.dart';
import '../../theme/infinity_theme.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final bookings = app.bookings;

    final pending = bookings.where((b) => b.status == BookingStatus.pending).length;
    final confirmed = bookings.where((b) => b.status == BookingStatus.confirmed).length;
    final done = bookings.where((b) => b.status == BookingStatus.done).length;

    double revenueEstimate = 0;
    for (final b in bookings) {
      if (b.status == BookingStatus.confirmed || b.status == BookingStatus.done) {
        revenueEstimate += b.price;
      }
    }

    return MarbleScaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/logo.png', height: 28),
            const SizedBox(width: 10),
            const Text('Painel • Nails Design'),
          ],
        ),
      ),
      child: app.ready
          ? Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 14, 18, 10),
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      StatPill(label: 'Pendentes', value: '$pending'),
                      StatPill(label: 'Confirmados', value: '$confirmed'),
                      StatPill(label: 'Concluídos', value: '$done'),
                      StatPill(label: 'Receita estimada', value: 'R\$ ${revenueEstimate.toStringAsFixed(0)}'),
                    ],
                  ),
                ),
                _TabBar(
                  index: _tab,
                  onChanged: (i) => setState(() => _tab = i),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: IndexedStack(
                    index: _tab,
                    children: [
                      _MarketingTab(plan: app.marketing),
                      _CalendarTab(plan: app.marketing),
                      _ScriptsTab(plan: app.marketing),
                      _FinanceTab(key: ValueKey(app.finance), plan: app.finance),
                      _BookingsTab(bookings: bookings),
                      const _TutorialsTab(),
                      const _InsightsTab(),
                    ],
                  ),
                ),
              ],
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}

class _TabBar extends StatelessWidget {
  final int index;
  final ValueChanged<int> onChanged;

  const _TabBar({required this.index, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final tabs = const [
      'Plano',
      'Calendário',
      'Roteiros',
      'Finanças',
      'Agendamentos',
      'Tutoriais',
      'Ideias',
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        children: List.generate(tabs.length, (i) {
          final active = i == index;
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: ChoiceChip(
              label: Text(tabs[i]),
              selected: active,
              onSelected: (_) => onChanged(i),
              selectedColor: InfinityTheme.champagne.withOpacity(0.18),
              side: BorderSide(color: Colors.black.withOpacity(0.08)),
            ),
          );
        }),
      ),
    );
  }
}

class _MarketingTab extends StatelessWidget {
  final MarketingPlan plan;
  const _MarketingTab({required this.plan});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      children: [
        InfinityCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTitle('Posicionamento'),
              Text(plan.positioning, style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 12),
              const SectionTitle('Oferta (stack)'),
              Text(plan.offerStack, style: Theme.of(context).textTheme.bodyLarge),
            ],
          ),
        ),
        const SizedBox(height: 12),
        InfinityCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTitle('Pilares de conteúdo'),
              const SizedBox(height: 4),
              ...plan.pillars.map((p) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.92),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.black.withOpacity(0.06)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p.title, style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 6),
                          Text('Canal: ${p.channel} • Frequência: ${p.frequency}', style: Theme.of(context).textTheme.bodyMedium),
                          const SizedBox(height: 8),
                          Text(p.notes, style: Theme.of(context).textTheme.bodyMedium),
                        ],
                      ),
                    ),
                  )),
              Text(
                'Dica: use o CTA “Agendar” sempre que mostrar resultado (antes/depois).',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CalendarTab extends StatelessWidget {
  final MarketingPlan plan;
  const _CalendarTab({required this.plan});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      children: [
        InfinityCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTitle('Datas e temas do ano'),
              const SizedBox(height: 8),
              ...plan.calendar.map((c) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      tileColor: Colors.white.withOpacity(0.90),
                      title: Text('${c.dateLabel} • ${c.when}'),
                      subtitle: Text(c.idea),
                      leading: const Icon(Icons.event),
                    ),
                  )),
              const SizedBox(height: 6),
              Text(
                'Ajuste o calendário conforme sua região e datas locais.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ScriptsTab extends StatelessWidget {
  final MarketingPlan plan;
  const _ScriptsTab({required this.plan});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      children: [
        ...plan.scripts.map((s) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InfinityCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.title, style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 10),
                    const Text('Hook'),
                    Text(s.hook, style: Theme.of(context).textTheme.bodyLarge),
                    const SizedBox(height: 10),
                    const Text('Passos'),
                    Text(s.steps, style: Theme.of(context).textTheme.bodyLarge),
                    const SizedBox(height: 10),
                    const Text('CTA'),
                    Text(s.cta, style: Theme.of(context).textTheme.bodyLarge),
                  ],
                ),
              ),
            )),
        InfinityCard(
          child: Text(
            'Próximo upgrade: editor de roteiros + exportar para PDF automaticamente.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}

class _FinanceTab extends StatefulWidget {
  final FinancePlan plan;
  const _FinanceTab({super.key, required this.plan});

  @override
  State<_FinanceTab> createState() => _FinanceTabState();
}

class _FinanceTabState extends State<_FinanceTab> {
  late TextEditingController revenue;
  late TextEditingController costs;
  late TextEditingController goal;

  int stage = 10;

  @override
  void initState() {
    super.initState();
    revenue = TextEditingController(text: widget.plan.monthlyRevenue.toStringAsFixed(0));
    costs = TextEditingController(text: widget.plan.monthlyCosts.toStringAsFixed(0));
    goal = TextEditingController(text: widget.plan.goalAmount.toStringAsFixed(0));
    stage = widget.plan.stagePercent;
  }

  @override
  void dispose() {
    revenue.dispose();
    costs.dispose();
    goal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final plan = app.finance;

    final fmt = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
    final monthlyInv = plan.monthlyInvestment;
    final selic = monthlyInv * plan.selicSplit;
    final ipca = monthlyInv * plan.ipcaSplit;

    final progress = (plan.totalInvested / plan.goalAmount).clamp(0.0, 1.0);

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      children: [
        InfinityCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTitle('Lucro e investimento', subtitle: 'Simulação simples (MVP)'),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: revenue,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(labelText: 'Faturamento mensal (R\$)'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: costs,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(labelText: 'Custos mensais (R\$)'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: goal,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(labelText: 'Meta (montar espaço) (R\$)'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<int>(
                      value: stage,
                      items: const [
                        DropdownMenuItem(value: 10, child: Text('Fase 1: 10%')),
                        DropdownMenuItem(value: 15, child: Text('Fase 2: 15%')),
                        DropdownMenuItem(value: 20, child: Text('Fase 3: 20%')),
                      ],
                      onChanged: (v) => setState(() => stage = v ?? 10),
                      decoration: const InputDecoration(labelText: '% do lucro para investir'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  StatPill(label: 'Lucro', value: fmt.format(plan.monthlyProfit)),
                  StatPill(label: 'Investimento/mês', value: fmt.format(monthlyInv)),
                  StatPill(label: 'SELIC (70%)', value: fmt.format(selic)),
                  StatPill(label: 'IPCA+ (30%)', value: fmt.format(ipca)),
                ],
              ),
              const SizedBox(height: 12),
              LinearProgressIndicator(value: progress, minHeight: 10),
              const SizedBox(height: 6),
              Text('Progresso: ${fmt.format(plan.totalInvested)} de ${fmt.format(plan.goalAmount)}', style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final newPlan = plan.copyWith(
                          monthlyRevenue: double.tryParse(revenue.text.replaceAll(',', '.')) ?? plan.monthlyRevenue,
                          monthlyCosts: double.tryParse(costs.text.replaceAll(',', '.')) ?? plan.monthlyCosts,
                          goalAmount: double.tryParse(goal.text.replaceAll(',', '.')) ?? plan.goalAmount,
                          stagePercent: stage,
                        );
                        await context.read<AppState>().saveFinance(newPlan);
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Plano financeiro salvo')));
                      },
                      icon: const Icon(Icons.save),
                      label: const Text('Salvar'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final updated = plan.copyWith(investedHistory: [...plan.investedHistory, plan.monthlyInvestment]);
                        await context.read<AppState>().saveFinance(updated);
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mês registrado')));
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Registrar mês'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        InfinityCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTitle('Histórico de aportes'),
              SizedBox(
                height: 220,
                child: LineChart(
                  LineChartData(
                    gridData: const FlGridData(show: false),
                    titlesData: const FlTitlesData(show: false),
                    borderData: FlBorderData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        isCurved: true,
                        barWidth: 3,
                        dotData: const FlDotData(show: false),
                        spots: [
                          for (int i = 0; i < plan.investedHistory.length; i++) FlSpot(i.toDouble(), plan.investedHistory[i]),
                        ],
                      )
                    ],
                  ),
                ),
              ),
              Text(
                'Próximo upgrade: projeção com taxa Selic/IPCA real, datas e comparação de cenários.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BookingsTab extends StatelessWidget {
  final List<Booking> bookings;
  const _BookingsTab({required this.bookings});

  @override
  Widget build(BuildContext context) {
    final df = DateFormat('dd/MM HH:mm');

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      children: [
        InfinityCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTitle('Agendamentos', subtitle: 'Pedidos e confirmação'),
              const SizedBox(height: 8),
              if (bookings.isEmpty)
                Text('Nenhum agendamento ainda.', style: Theme.of(context).textTheme.bodyMedium)
              else
                ...bookings.map((b) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        tileColor: Colors.white.withOpacity(0.92),
                        leading: _StatusDot(status: b.status),
                        title: Text('${b.clientName} • ${b.service}'),
                        subtitle: Text('${df.format(b.dateTime)} • R\$ ${b.price.toStringAsFixed(0)}\n${b.phone}${b.notes.isNotEmpty ? ' • ${b.notes}' : ''}'),
                        trailing: PopupMenuButton<String>(
                          onSelected: (v) {
                            final app = context.read<AppState>();
                            BookingStatus next = b.status;
                            if (v == 'confirm') next = BookingStatus.confirmed;
                            if (v == 'done') next = BookingStatus.done;
                            if (v == 'cancel') next = BookingStatus.canceled;
                            app.updateBooking(b.copyWith(status: next));
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(value: 'confirm', child: Text('Confirmar')),
                            PopupMenuItem(value: 'done', child: Text('Concluir')),
                            PopupMenuItem(value: 'cancel', child: Text('Cancelar')),
                          ],
                        ),
                      ),
                    )),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatusDot extends StatelessWidget {
  final BookingStatus status;
  const _StatusDot({required this.status});

  @override
  Widget build(BuildContext context) {
    Color c = Colors.grey;
    switch (status) {
      case BookingStatus.pending:
        c = Colors.orange;
        break;
      case BookingStatus.confirmed:
        c = Colors.blue;
        break;
      case BookingStatus.done:
        c = Colors.green;
        break;
      case BookingStatus.canceled:
        c = Colors.red;
        break;
    }
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(color: c, shape: BoxShape.circle),
    );
  }
}

class _TutorialsTab extends StatelessWidget {
  const _TutorialsTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      children: [
        InfinityCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTitle('Tutoriais (PDF)', subtitle: 'Central de materiais'),
              Text(
                'Aqui vamos colocar os PDFs dos tutoriais: passo a passo, lista de materiais, esmaltes, fotos e dicas.\n\n'
                'MVP: lista de links (Drive/Dropbox) + visualização via WebView.\n'
                'Upgrade: upload direto + biblioteca com tags (Carnaval, Noiva, 15 anos…).',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InsightsTab extends StatelessWidget {
  const _InsightsTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      children: [
        InfinityCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTitle('Ideias e parcerias'),
              Text(
                '• Dia da noiva: pacote unha + maquiagem (parceria)\n'
                '• 15 anos: parceria com salão de festas + escola\n'
                '• Grupo de mulheres: networking + agenda VIP\n'
                '• Conteúdo: “quanto custa montar X” + bastidores + tendências\n'
                '• Oferta recorrente: plano de manutenção mensal com prioridade de horários',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
