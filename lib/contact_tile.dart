import 'package:material_ui/material_ui.dart';

class ContactTile extends StatelessWidget {
  const ContactTile({super.key, required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: ListTile(
        leading: Icon(icon, color: theme.colorScheme.primary),
        title: Text(label),
      ),
    );
  }
}