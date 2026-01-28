# Infinity Dashboard (Flutter)

Um projeto Flutter (web + mobile) para a **Infinity Beauty House (Luana)** com:
- **Landing Page** (cliente) com CTA para agendar (online) e/ou WhatsApp
- **Agendamento** (cliente): escolha do serviço, data/horário e envio do pedido
- **Painel Admin (Nails Design)**: gestão de agendamentos, plano de marketing, calendário editorial, roteiros, finanças/investimentos e insights
- **Armazenamento local** (SharedPreferences) — roda sem backend.  
  > Fácil plugar Firebase/Firestore depois (camada `repository` pronta).

## Como rodar

1. Instale Flutter (>= 3.19) e rode:
```bash
flutter pub get
flutter run -d chrome
```
ou Android:
```bash
flutter run
```

## Rotas

- `/` Landing (cliente)
- `/book` Agendamento (cliente)
- `/dashboard/admin` Painel (Nails Design)
- `/dashboard/client` Portal do cliente (histórico / próximos agendamentos)

## Personalização (logo e paleta)

- Troque `assets/logo.png` pela logo oficial.
- Ajuste cores em `lib/theme/infinity_theme.dart`

## Observação importante
Este MVP usa **storage local**. Em produção, recomenda-se:
- Firebase Auth (admin)
- Firestore (agendamentos + conteúdo)
- Cloud Functions (notificações/WhatsApp/Email)
