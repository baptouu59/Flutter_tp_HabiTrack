import 'package:flutter/material.dart';
import 'habit.dart';
import 'add_habit_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Habit> _habits = [];

  int get _totalHabits => _habits.length;

  int get _completedToday => _habits.where((h) => h.isCompletedToday).length;

  Future<void> _goToAddHabit() async {
    final Habit? result = await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const AddHabitPage()));
    if (result != null) {
      setState(() {
        _habits.add(result);
      });
    }
  }

  void _toggleToday(Habit habit) {
    setState(() {
      habit.toggleForDate();
    });
  }

  void _deleteHabit(Habit habit) {
    setState(() {
      _habits.removeWhere((h) => h.id == habit.id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Supprimé: ${habit.name}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HabiTrack')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _StatChip(
                  label: 'Total',
                  value: '$_totalHabits',
                  icon: Icons.list_alt,
                ),
                _StatChip(
                  label: 'Complétées aujourd\'hui',
                  value: '$_completedToday',
                  icon: Icons.check_circle,
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: _habits.isEmpty
                ? const _EmptyState()
                : ListView.builder(
                    itemCount: _habits.length,
                    itemBuilder: (context, index) {
                      final habit = _habits[index];
                      final streak = habit.consecutiveStreak();
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: ListTile(
                          leading: Checkbox(
                            value: habit.isCompletedToday,
                            onChanged: (_) => _toggleToday(habit),
                          ),
                          title: Text(habit.name),
                          subtitle: Text(
                            'Série: $streak jour${streak > 1 ? "s" : ""}',
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => _deleteHabit(habit),
                            tooltip: 'Supprimer',
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _goToAddHabit,
        icon: const Icon(Icons.add),
        label: const Text('Ajouter'),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.flag_outlined, size: 48),
            SizedBox(height: 12),
            Text(
              'Aucune habitude pour l\'instant.\nAjoutez-en une pour commencer !',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  const _StatChip({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 18),
      label: Column(
        children: [
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Text(label),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
    );
  }
}
