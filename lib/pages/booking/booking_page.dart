import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';

import '../../app_state/app_state.dart';
import '../../models/booking.dart';
import '../../ui/widgets.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final _formKey = GlobalKey<FormState>();

  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _notes = TextEditingController();

  late String _service;
  late double _price;

  DateTime _date = DateTime.now().add(const Duration(days: 1));
  TimeOfDay _time = const TimeOfDay(hour: 10, minute: 0);

  final _services = const [
    ('Alongamento em Gel', 180.0),
    ('Manutenção', 120.0),
    ('Nail Art (add-on)', 40.0),
    ('Spa das Mãos', 50.0),
    ('Combo Noiva (unha + make)', 450.0),
    ('Combo 15 anos (unha + make)', 350.0),
  ];

  @override
  void initState() {
    super.initState();
    _service = _services.first.$1;
    _price = _services.first.$2;
  }


  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final df = DateFormat('dd/MM/yyyy');

    return MarbleScaffold(
      appBar: AppBar(
        title: const Text('Agendamento'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
        actions: [
          TextButton(
            onPressed: () => context.go('/dashboard/admin'),
            child: const Text('Admin'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        children: [
          InfinityCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionTitle('Escolha seu serviço', subtitle: 'Depois informe o melhor horário'),
                DropdownButtonFormField<String>(
                  value: _service,
                  items: _services
                      .map((e) => DropdownMenuItem(value: e.$1, child: Text('${e.$1} • R\$ ${e.$2.toStringAsFixed(0)}')))
                      .toList(),
                  onChanged: (v) {
                    if (v == null) return;
                    setState(() {
                      _service = v;
                      _price = _services.firstWhere((e) => e.$1 == v).$2;
                    });
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: context,
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(const Duration(days: 180)),
                            initialDate: _date,
                          );
                          if (picked != null) setState(() => _date = picked);
                        },
                        icon: const Icon(Icons.date_range),
                        label: Text('Data: ${df.format(_date)}'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          final picked = await showTimePicker(
                            context: context,
                            initialTime: _time,
                          );
                          if (picked != null) setState(() => _time = picked);
                        },
                        icon: const Icon(Icons.schedule),
                        label: Text('Hora: ${_time.format(context)}'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          InfinityCard(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionTitle('Seus dados'),
                  TextFormField(
                    controller: _name,
                    decoration: const InputDecoration(labelText: 'Nome'),
                    validator: (v) => (v == null || v.trim().length < 2) ? 'Digite seu nome' : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _phone,
                    decoration: const InputDecoration(labelText: 'WhatsApp (com DDD)'),
                    keyboardType: TextInputType.phone,
                    validator: (v) => (v == null || v.trim().length < 8) ? 'Digite um número válido' : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _notes,
                    decoration: const InputDecoration(labelText: 'Observações (opcional)'),
                    minLines: 2,
                    maxLines: 4,
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: app.ready
                              ? () async {
                                  if (!_formKey.currentState!.validate()) return;
                                  final dt = DateTime(_date.year, _date.month, _date.day, _time.hour, _time.minute);
                                  final booking = Booking(
                                    id: const Uuid().v4(),
                                    clientName: _name.text.trim(),
                                    phone: _phone.text.trim(),
                                    service: _service,
                                    dateTime: dt,
                                    price: _price,
                                    notes: _notes.text.trim(),
                                    status: BookingStatus.pending,
                                  );
                                  await context.read<AppState>().addBooking(booking);
                                  if (!mounted) return;
                                  showDialog(
                                    context: context,
                                    builder: (_) => AlertDialog(
                                      title: const Text('Pedido enviado ✨'),
                                      content: const Text('Seu agendamento ficou como PENDENTE. Vamos confirmar por WhatsApp!'),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                            context.go('/dashboard/client');
                                          },
                                          child: const Text('Ver meus agendamentos'),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                            context.go('/');
                                          },
                                          child: const Text('Voltar'),
                                        ),
                                      ],
                                    ),
                                  );
                                }
                              : null,
                          child: const Text('Enviar pedido de agendamento'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Ao enviar, a Infinity confirma o horário. Você também pode agendar direto no WhatsApp.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
