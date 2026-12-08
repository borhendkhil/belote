import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';

/// Durée d'affichage d'une bulle d'action près du siège qui l'a effectuée.
const actionBubbleDuration = Duration(milliseconds: 3200);

/// Clé de traduction associée à une action jouable en bulle.
///
/// Aucune bulle n'est produite pour l'ouverture du pli : celle-ci est indiquée
/// par la pièce dorée du [LeadCoin].
String? actionBubbleKey(String type) => switch (type) {
      'pass' => 'bubblePass',
      'bid' => 'bid',
      'capot' => 'capot',
      'counter' => 'counter',
      'surcounter' => 'surcounter',
      'belote' => 'bubbleBelote',
      'rebelote' => 'bubbleRebelote',
      _ => null,
    };

/// Bulle d'action affichée près d'un joueur (passe, enchère, belote, etc.).
/// Plus grande et contrastée pour rester lisible pendant les enchères.
class PlayerActionBubble extends StatelessWidget {
  const PlayerActionBubble({
    super.key,
    required this.action,
    required this.label,
    required this.seat,
    this.compact = false,
  });

  final String action;
  final String label;
  final int seat;
  final bool compact;

  static Color colorOf(String action) => switch (action) {
        'pass' => const Color(0xFF5C8178),
        'bid' => const Color(0xFFF2D48A),
        'capot' => const Color(0xFFFFC857),
        'counter' => const Color(0xFFFF8A65),
        'surcounter' => const Color(0xFFFF6E6E),
        'belote' => AppTheme.gold,
        'rebelote' => const Color(0xFF78D4C5),
        _ => AppTheme.muted,
      };

  Color get color => colorOf(action);

  bool get _darkInk => action != 'pass';

  IconData get _icon => switch (action) {
        'pass' => Icons.block,
        'bid' => Icons.gavel,
        'capot' => Icons.workspace_premium,
        'counter' => Icons.close,
        'surcounter' => Icons.bolt,
        'belote' => Icons.music_note,
        'rebelote' => Icons.auto_awesome,
        _ => Icons.chat_bubble_outline,
      };

  @override
  Widget build(BuildContext context) {
    final ink = _darkInk ? AppTheme.feltDeep : AppTheme.cream;
    return Semantics(
      label: label,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 10 : 14,
          vertical: compact ? 6 : 8,
        ),
        decoration: BoxDecoration(
          color: color,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(14),
            topRight: Radius.circular(14),
            bottomRight: Radius.circular(4),
            bottomLeft: Radius.circular(14),
          ),
          border: Border.all(color: ink.withValues(alpha: 0.28), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.42),
              blurRadius: 12,
              spreadRadius: 0.5,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(_icon, size: compact ? 13 : 16, color: ink),
            SizedBox(width: compact ? 5 : 7),
            Text(
              label,
              style: TextStyle(
                color: ink,
                fontSize: compact ? 12 : 14,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
