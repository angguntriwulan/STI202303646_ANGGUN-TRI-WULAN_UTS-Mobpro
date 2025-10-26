import 'package:flutter/material.dart';
import '../models/event_model.dart';
import 'add_event_page.dart';
import 'event_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Event> _events = [];

  void _addEvent(Event event) {
    setState(() {
      _events.add(event);
    });
  }

  Future<void> _navigateToAddEvent() async {
    final newEvent = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddEventPage()),
    );

    if (newEvent != null && newEvent is Event) {
      _addEvent(newEvent);
    }
  }

  void _navigateToDetail(Event event) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => EventDetailPage(event: event)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Event Planner'),
      ),
      body: _events.isEmpty
          ? const Center(child: Text('No events added yet.'))
          : ListView.builder(
              itemCount: _events.length,
              itemBuilder: (context, index) {
                final event = _events[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(event.title),
                    subtitle: Text(
                      '${event.category} • ${event.location}\n'
                      '${event.dateTime.day}/${event.dateTime.month}/${event.dateTime.year} '
                      '${event.dateTime.hour}:${event.dateTime.minute.toString().padLeft(2, '0')}',
                    ),
                    isThreeLine: true,
                    onTap: () => _navigateToDetail(event),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddEvent,
        child: const Icon(Icons.add),
      ),
    );
  }
}
