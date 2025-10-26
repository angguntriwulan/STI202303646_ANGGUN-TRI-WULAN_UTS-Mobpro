// lib/pages/event_list_page.dart
import 'package:flutter/material.dart';
import '../models/event_model.dart';
// ignore: unused_import
import '../services/storage_service.dart' hide Event;
import '../widgets/event_card.dart';
import 'event_detail_page.dart';
import 'add_event_page.dart';

class EventListPage extends StatefulWidget {
  const EventListPage({super.key});

  @override
  State<EventListPage> createState() => _EventListPageState();
}

class _EventListPageState extends State<EventListPage> {
  List<Event> events = [];
  final StorageService storage = StorageService();

  @override
  void initState() {
    super.initState();
    _loadEvents();
  }

  Future<void> _loadEvents() async {
    final loaded = await storage.readEvents();
    setState(() => events = loaded);
  }

  Future<void> _addEvent(Event event) async {
    await storage.saveEvent(event);
    _loadEvents();
  }

  void _goToAddEvent() async {
    final newEvent = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddEventPage()),
    );
    if (newEvent != null && newEvent is Event) {
      await _addEvent(newEvent);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Event')),
      body: events.isEmpty
          ? const Center(child: Text('Belum ada event.'))
          : ListView.builder(
              itemCount: events.length,
              itemBuilder: (context, index) {
                final e = events[index];
                return EventCard(
                  event: e,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EventDetailPage(event: e),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _goToAddEvent,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class StorageService {
  Future readEvents() async {}
  
  Future<void> saveEvent(Event event) async {}
}
