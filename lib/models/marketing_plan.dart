import 'dart:convert';

class ContentItem {
  final String title;
  final String channel; // Instagram, YouTube, WhatsApp
  final String frequency; // ex: 3x/semana
  final String notes;

  const ContentItem({
    required this.title,
    required this.channel,
    required this.frequency,
    required this.notes,
  });

  Map<String, dynamic> toMap() => {
        'title': title,
        'channel': channel,
        'frequency': frequency,
        'notes': notes,
      };

  static ContentItem fromMap(Map<String, dynamic> map) => ContentItem(
        title: map['title'],
        channel: map['channel'],
        frequency: map['frequency'],
        notes: map['notes'],
      );
}

class CalendarTheme {
  final String dateLabel; // ex: Carnaval, Dia das Mães
  final String when; // ex: Fevereiro
  final String idea;

  const CalendarTheme({
    required this.dateLabel,
    required this.when,
    required this.idea,
  });

  Map<String, dynamic> toMap() => {'dateLabel': dateLabel, 'when': when, 'idea': idea};
  static CalendarTheme fromMap(Map<String, dynamic> map) =>
      CalendarTheme(dateLabel: map['dateLabel'], when: map['when'], idea: map['idea']);
}

class ScriptTemplate {
  final String title;
  final String hook;
  final String steps;
  final String cta;

  const ScriptTemplate({
    required this.title,
    required this.hook,
    required this.steps,
    required this.cta,
  });

  Map<String, dynamic> toMap() => {'title': title, 'hook': hook, 'steps': steps, 'cta': cta};
  static ScriptTemplate fromMap(Map<String, dynamic> map) => ScriptTemplate(
        title: map['title'],
        hook: map['hook'],
        steps: map['steps'],
        cta: map['cta'],
      );
}

class MarketingPlan {
  final String positioning;
  final String offerStack;
  final List<ContentItem> pillars;
  final List<CalendarTheme> calendar;
  final List<ScriptTemplate> scripts;

  const MarketingPlan({
    required this.positioning,
    required this.offerStack,
    required this.pillars,
    required this.calendar,
    required this.scripts,
  });

  Map<String, dynamic> toMap() => {
        'positioning': positioning,
        'offerStack': offerStack,
        'pillars': pillars.map((e) => e.toMap()).toList(),
        'calendar': calendar.map((e) => e.toMap()).toList(),
        'scripts': scripts.map((e) => e.toMap()).toList(),
      };

  String toJson() => jsonEncode(toMap());
  static MarketingPlan fromJson(String raw) => fromMap(jsonDecode(raw) as Map<String, dynamic>);

  static MarketingPlan fromMap(Map<String, dynamic> map) => MarketingPlan(
        positioning: map['positioning'],
        offerStack: map['offerStack'],
        pillars: (map['pillars'] as List).map((e) => ContentItem.fromMap((e as Map).cast<String, dynamic>())).toList(),
        calendar: (map['calendar'] as List).map((e) => CalendarTheme.fromMap((e as Map).cast<String, dynamic>())).toList(),
        scripts: (map['scripts'] as List).map((e) => ScriptTemplate.fromMap((e as Map).cast<String, dynamic>())).toList(),
      );

  static MarketingPlan initial() => const MarketingPlan(
        positioning: 'Rainha da Experiência VIP • Padrão Infinity (gel premium)',
        offerStack: 'Agendamento online + WhatsApp VIP • Pacotes (noiva/15 anos) • Manutenção recorrente',
        pillars: [
          ContentItem(
            title: 'Padrão Infinity (bastidores e excelência)',
            channel: 'Instagram / TikTok',
            frequency: '3x semana',
            notes: 'Close, iluminação cinematográfica, antes/depois, detalhes de acabamento.'
          ),
          ContentItem(
            title: 'Transformação real (histórias e provas)',
            channel: 'Instagram / WhatsApp',
            frequency: '2x semana',
            notes: 'Depoimentos, prints, mini entrevistas, storytelling curto.'
          ),
          ContentItem(
            title: 'Diário do Império (rotina, compras, evolução)',
            channel: 'YouTube',
            frequency: '1x semana',
            notes: 'Vlog no centro comprando materiais, comparando preços e possibilidades.'
          ),
        ],
        calendar: [
          CalendarTheme(dateLabel: 'Carnaval', when: 'Fevereiro', idea: 'Nail art cromada, glitter gel, francesinha neon, combos para bloco.'),
          CalendarTheme(dateLabel: 'Dia das Mães', when: 'Maio', idea: 'Combo mãe&filha + designs clássicos (nude/champagne) e vouchers.'),
          CalendarTheme(dateLabel: 'Dia dos Namorados', when: 'Junho', idea: 'Hearts minimal + vermelhos premium + oferta de manutenção.'),
          CalendarTheme(dateLabel: 'Noivas', when: 'Ano todo', idea: 'Pacote unha+make (parceria) + prova e agenda antecipada.'),
          CalendarTheme(dateLabel: '15 anos', when: 'Agosto-Dez', idea: 'Parcerias com salões e escolas + temas (rosa, lilás, brilho, strass).' ),
        ],
        scripts: [
          ScriptTemplate(
            title: 'Reels 12s • “3 erros que destroem seu gel”',
            hook: 'Você faz gel e ele descola? Provavelmente é um desses 3 erros…',
            steps: '1) Preparação (cutícula/oleosidade)\n2) Curvatura e ponto de tensão\n3) Selagem e finalização',
            cta: 'Quer que eu avalie sua unha e indique o melhor formato? Clica em “Agendar” no link do perfil.'
          ),
          ScriptTemplate(
            title: 'Vlog • Compras no centro (materiais + preços)',
            hook: 'Hoje eu vou te mostrar o que dá pra fazer com cada material — mesmo os mais baratos.',
            steps: 'Mostra 5 itens, fala preço, mostra 2 designs possíveis por item, finaliza com exemplo aplicado.',
            cta: 'Se você quer um tutorial completo, comenta “QUERO” que eu subo o PDF aqui no painel.'
          ),
        ],
      );
}
