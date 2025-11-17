import 'package:flutter/material.dart';
import 'package:medecine_app_landing/data/repos/doctor_fake_repo.dart';
import 'package:medecine_app_landing/data/models/specialist_preview.dart';
import 'package:medecine_app_landing/data/models/doctor_details.dart';

import 'widgets/doctor_header.dart';
import 'widgets/appointment_tabs.dart';
import 'widgets/schedule_section.dart';
import 'widgets/timing_section.dart';
import 'widgets/location_section.dart';

class DoctorDetailsPage extends StatefulWidget {
  final String id;
  final SpecialistPreview? preview;

  const DoctorDetailsPage({
    super.key,
    required this.id,
    this.preview,
  });

  @override
  State<DoctorDetailsPage> createState() => _DoctorDetailsPageState();
}

class _DoctorDetailsPageState extends State<DoctorDetailsPage> {
  late Future<DoctorDetails> _future;

  @override
  void initState() {
    super.initState();
    _future = DoctorFakeRepo.loadById(widget.id);
  }

  @override
  void didUpdateWidget(covariant DoctorDetailsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.id != widget.id) {
      _future = DoctorFakeRepo.loadById(widget.id);
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final fallbackTitle = widget.preview?.speciality ?? 'Doctor';

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          fallbackTitle,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
        ),
        actions: const [
          Icon(Icons.star_border),
          SizedBox(width: 12),
          Icon(Icons.share_outlined),
          SizedBox(width: 12),
        ],
      ),
      body: FutureBuilder<DoctorDetails>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            if (widget.preview != null) {
              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(widget.preview!.name,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  Text(widget.preview!.speciality),
                  const SizedBox(height: 12),
                  const LinearProgressIndicator(),
                ],
              );
            }
            return const Center(child: CircularProgressIndicator());
          }

          if (snap.hasError) {
            return Center(child: Text('Eroare: ${snap.error}'));
          }
          if (!snap.hasData) {
            return const SizedBox.shrink();
          }

          final d = snap.data!;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              DoctorHeader(details: d),
              const SizedBox(height: 12),
              const AppointmentTabs(),
              const SizedBox(height: 12),
              ScheduleSection(details: d),
              const SizedBox(height: 22),
              const Text('Timing', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              const SizedBox(height: 12),
              TimingSection(items: d.timing),
              const SizedBox(height: 22),
              const Text('Location', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              const SizedBox(height: 12),
              LocationSection(items: d.locations),
            ],
          );
        },
      ),
    );
  }
}
