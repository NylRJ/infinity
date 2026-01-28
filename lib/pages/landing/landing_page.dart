import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../ui/widgets.dart';
import '../../theme/infinity_theme.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MarbleScaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/logo.png', height: 32),
            const SizedBox(width: 10),
            const Text('Infinity Beauty House'),
          ],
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
                Text(
                  'Unhas em gel premium • Experiência VIP',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Agende em poucos cliques. Você escolhe o serviço, o melhor horário e a gente confirma rapidinho.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => context.go('/book'),
                      icon: const Icon(Icons.calendar_month),
                      label: const Text('Agendar online'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {
                        // CTA WhatsApp (edite o número)
                        const phone = '5521965611594';
                        const msg = 'Olá! Quero agendar um horário na Infinity Beauty House ✨';
                        final uri = Uri.parse('https://wa.me/$phone?text=${Uri.encodeComponent(msg)}');
                        // ignore: deprecated_member_use
                        // Para web: launchUrl do url_launcher (opt-in). Mantemos simples aqui.
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Abra no navegador: $uri')),
                        );
                      },
                      icon: const Icon(Icons.chat_bubble_outline),
                      label: const Text('Agendar no WhatsApp'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _Services(),
          const SizedBox(height: 14),
          _SocialProof(),
          const SizedBox(height: 14),
          InfinityCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionTitle('Pacotes especiais', subtitle: 'Noiva • 15 anos • Eventos'),
                Text(
                  '• Dia da noiva: unha + make (parceria) + prova + agenda antecipada\n'
                  '• 15 anos: temas personalizados + combo com maquiagem\n'
                  '• Parcerias: salão de festa, escolas, grupos de mulheres e networking',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          InfinityCard(
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Quer garantir seu horário? Clique em agendar agora.',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => context.go('/book'),
                  child: const Text('Agendar'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Services extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final items = const [
      ('Alongamento em Gel', 'Estrutura, ponto de tensão e acabamento premium.'),
      ('Manutenção', 'Durabilidade + estética impecável.'),
      ('Nail Art', 'Cromado, glitter gel, francesinha e designs do momento.'),
      ('Spa das Mãos', 'Hidratação e cuidado completo.'),
    ];

    return InfinityCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle('Serviços', subtitle: 'Escolha o seu e agende em 1 minuto'),
          const SizedBox(height: 6),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: items.map((e) {
              return SizedBox(
                width: 320,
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
                      Text(e.$1, style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 6),
                      Text(e.$2, style: Theme.of(context).textTheme.bodyMedium),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: InfinityTheme.champagne.withOpacity(0.16),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: const Text('Premium'),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _SocialProof extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InfinityCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle('Prova social', subtitle: 'O que as clientes dizem'),
          const SizedBox(height: 6),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              _TestimonialCard(
                name: 'Cliente',
                text: '“Durou muito e o acabamento ficou perfeito. Atendimento VIP!”',
              ),
              _TestimonialCard(
                name: 'Cliente',
                text: '“Meu cromado ficou surreal. Parece unha de filme!”',
              ),
              _TestimonialCard(
                name: 'Cliente',
                text: '“Organização e cuidado em cada detalhe. Amei.”',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  final String name;
  final String text;

  const _TestimonialCard({required this.name, required this.text});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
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
            Text(name, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(text, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
