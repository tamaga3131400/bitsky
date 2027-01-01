import 'package:material_ui/material_ui.dart';

/// Scrollbarer Inhalt einer Seite. Auf dem Mac nicht breiter als gut lesbar.
///
/// Absichtlich keine [ListView]: Die baut Felder außerhalb des Bildschirms ab,
/// und ein Formular würde sie beim Sichern nicht prüfen.
class PageBody extends StatelessWidget {
  const new({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    bottom: false,
    child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      ),
    ),
  );
}
