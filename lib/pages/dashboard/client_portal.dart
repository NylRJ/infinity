import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../../app_state/app_state.dart';
import '../../models/booking.dart';
import '../../ui/widgets.dart';

class ClientPortal extends StatelessWidget {
  const ClientPortal({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final df = DateFormat('dd/MM HH:mm');

    // MVP: mostra todos os agendamentos (em produção filtrar por phone/login)
    final items = app.bookings;

    return MarbleScaffold(
      appBar: AppBar(
        title: const Text('Portal do Cliente'),
      ),
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        children: [
          InfinityCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionTitle('Meus agendamentos', subtitle: 'Status e próximos horários'),
                if (items.isEmpty)
                  Text('Você ainda não tem agendamentos.',
                      style: Theme.of(context).textTheme.bodyLarge)
                else
                  ...items.map((b) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          tileColor: Colors.white.withOpacity(0.92),
                          leading: Icon(_iconFor(b.status)),
                          title: Text(b.service),
                          subtitle: Text('${df.format(b.dateTime)} • ${_labelFor(b.status)}'),
                        ),
                      )),
                const SizedBox(height: 6),
                Text(
                  'Upgrade: login via WhatsApp/OTP para cada cliente ver só os próprios agendamentos.',
                  style: Theme.of(context).textTheme.bodyMedium,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  static IconData _iconFor(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending:
        return Icons.hourglass_bottom;
      case BookingStatus.confirmed:
        return Icons.verified;
      case BookingStatus.done:
        return Icons.check_circle;
      case BookingStatus.canceled:
        return Icons.cancel;
    }
  }

  static String _labelFor(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending:
        return 'Pendente (aguardando confirmação)';
      case BookingStatus.confirmed:
        return 'Confirmado';
      case BookingStatus.done:
        return 'Concluído';
      case BookingStatus.canceled:
        return 'Cancelado';
    }
  }
}
