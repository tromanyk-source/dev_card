import 'package:material_ui/material_ui.dart';

import 'contact_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onToggleTheme});

  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Візитівка'),
        backgroundColor: theme.colorScheme.inversePrimary,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const SizedBox(height: 16),
              CircleAvatar(
                radius: 56,
                backgroundColor: theme.colorScheme.primaryContainer,
                child: Text(
                  'ІП',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Тарас Романюк',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall,
              ),
              Text(
                'Студент ',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 24),
              const ContactTile(icon: Icons.phone, label: '+380 00 000 00 00'),
              const ContactTile(icon: Icons.email, label: 't.romanyk@istu.edu.ua'),
              const ContactTile(icon: Icons.code, label: 'github.com/tromanuk'),
              const ContactTile(icon: Icons.location_on, label: 'Луцьк, Україна'),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: onToggleTheme,
                icon: const Icon(Icons.brightness_6),
                label: const Text('Змінити тему'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}