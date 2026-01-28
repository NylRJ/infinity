import 'package:flutter/material.dart';
import '../../../../core/theme/infinity_typography.dart';
import '../../../../core/theme/infinity_colors.dart';
import '../../../../core/widgets/infinity_button.dart';
import '../../../../core/widgets/infinity_scaffold.dart';
import '../../../../core/widgets/infinity_card.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return InfinityScaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildNavBar(),
            _buildHero(context),
            _buildServices(context),
            _buildAbout(context), // Added About placeholder
            const SizedBox(height: 100), // Bottom spacer
          ],
        ),
      ),
    );
  }

  Widget _buildNavBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          Image.asset('assets/logo_full.png', height: 45, fit: BoxFit.contain),

          // Desktop Menu
          Row(
            children: [
              _navItem('Serviços'),
              _navItem('Mentoria & Cursos'), // Matches Design
              _navItem('Depoimentos'), // Matches Design
              _navItem('Sobre'),
              const SizedBox(width: 24),
              // Login/Agendar
              _navItem('Login'), // Just a text link in design
              const SizedBox(width: 8),
              InfinityButton(
                label: 'Agendar',
                onPressed: () {}, // Action
                style: InfinityButtonStyle.primary,
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _navItem(String label) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Text(label, style: InfinityTypography.bodyMedium),
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(40, 40, 0, 80),
      child: Row(
        children: [
          // Left Content
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Beleza elevada\nà sua melhor versão.',
                  style: InfinityTypography.displayLarge.copyWith(fontSize: 64, height: 1.1),
                ),
                const SizedBox(height: 24),
                Text(
                  'Um espaço de estética premium, cuidado humano e transformação real.',
                  style: InfinityTypography.bodyLarge.copyWith(color: InfinityColors.inkLight),
                ),
                const SizedBox(height: 40),
                Row(
                  children: [
                    InfinityButton(label: 'Agendar agora', onPressed: () {}),
                    const SizedBox(width: 20),
                    TextButton(
                      onPressed: () {},
                      child: Text('Ver serviços', style: InfinityTypography.button.copyWith(color: InfinityColors.ink, decoration: TextDecoration.underline)),
                    )
                  ],
                )
              ],
            ),
          ),
          // Right Image (With rounded left border)
          Expanded(
            flex: 6,
            child: Container(
              height: 650,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(topLeft: Radius.circular(300), bottomLeft: Radius.circular(300)),
                // Shadow for depth
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 30, offset: Offset(0, 10))],
              ),
              clipBehavior: Clip.antiAlias, // Clip image
              child: Image.asset(
                'assets/hero_lounge.png',
                fit: BoxFit.cover,
                alignment: Alignment.center,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServices(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Text('Nossos Serviços', style: InfinityTypography.displayMedium),
          const SizedBox(height: 40),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            children: [
              _serviceCard('Unhas', 'Manicure e pedicure impecáveis.', Icons.pan_tool_alt),
              _serviceCard('Cílios', 'Extensão, volume e curvatura.', Icons.visibility),
              _serviceCard('Sobrancelhas', 'Design e micropigmentação.', Icons.face),
              _serviceCard('Cabelo', 'Cortes, coloração e penteados.', Icons.content_cut),
            ],
          )
        ],
      ),
    );
  }

  Widget _serviceCard(String title, String subtitle, IconData icon) {
    return SizedBox(
      width: 300,
      child: InfinityCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 40, color: InfinityColors.champagneDark),
            const SizedBox(height: 16),
            Text(title, style: InfinityTypography.displaySmall.copyWith(fontSize: 22)),
            const SizedBox(height: 8),
            Text(subtitle, style: InfinityTypography.bodyMedium),
            const SizedBox(height: 24),
            Align(
              alignment: Alignment.bottomRight,
              child: InfinityButton(
                label: 'Agendar',
                onPressed: () {},
                style: InfinityButtonStyle.outline,
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildAbout(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Sobre a INFINITY', style: InfinityTypography.displayMedium),
                const SizedBox(height: 24),
                Text(
                  'A INFINITY nasceu para ser mais que um salão. É um espaço onde estética, autoestima e acolhimento caminham juntos.',
                  style: InfinityTypography.bodyLarge,
                ),
                const SizedBox(height: 16),
                _checkItem('Inclusivo'),
                _checkItem('Profissionais selecionadas'),
                _checkItem('Ambiente premium'),
                const SizedBox(height: 32),
                InfinityButton(label: 'Agendar agora', style: InfinityButtonStyle.secondary, onPressed: () {}),
              ],
            ),
          ),
          const SizedBox(width: 60),
          // Placeholder for the "About" image from design (Women drinking coffee)
          // Using another asset as placeholder or just marble container for now
          Expanded(
            child: Container(
              height: 400,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(topRight: Radius.circular(200), topLeft: Radius.circular(20) // Asymmetric
                      ),
                  image: const DecorationImage(
                    image: AssetImage('assets/marble.jpg'), // Placeholder until specific asset identified
                    fit: BoxFit.cover,
                  )),
            ),
          )
        ],
      ),
    );
  }

  Widget _checkItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: InfinityColors.champagneDark, size: 20),
          const SizedBox(width: 8),
          Text(text, style: InfinityTypography.bodyMedium),
        ],
      ),
    );
  }
}
