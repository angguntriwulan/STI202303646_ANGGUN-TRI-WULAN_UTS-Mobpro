import 'dart:io';
import 'package:flutter/material.dart';
import '../models/event_model.dart';

class EventDetailPage extends StatelessWidget {
  final Event event;

  const EventDetailPage({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(event.title),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Judul Event ---
              Text(
                event.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),

              // --- Informasi kategori dan tanggal ---
              Row(
                children: [
                  Icon(Icons.category, color: Colors.grey[700]),
                  const SizedBox(width: 6),
                  Text(
                    event.category,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const Spacer(),
                  Icon(Icons.calendar_today, color: Colors.grey[700]),
                  const SizedBox(width: 6),
                  Text(
                    "${event.dateTime.day}/${event.dateTime.month}/${event.dateTime.year}",
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // --- Gambar Event (jika ada) ---
              if (event.imagePath != null && event.imagePath!.isNotEmpty)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    File(event.imagePath!),
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

              const SizedBox(height: 20),

              // --- Deskripsi Event ---
              const Text(
                "Deskripsi",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                event.description,
                style: const TextStyle(fontSize: 16, height: 1.4),
              ),

              const SizedBox(height: 30),

              // --- Tombol Aksi (misalnya edit/hapus) ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Fitur Edit belum diaktifkan')),
                      );
                    },
                    icon: const Icon(Icons.edit),
                    label: const Text("Edit Event"),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back),
                    label: const Text("Kembali"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
