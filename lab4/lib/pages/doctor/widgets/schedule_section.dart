import 'package:flutter/material.dart';
// înlocuiește repo-ul cu modelul:
import '../../../data/models/doctor_details.dart';

class ScheduleSection extends StatefulWidget {
  final DoctorDetails details;
  const ScheduleSection({super.key, required this.details});

  @override
  State<ScheduleSection> createState() => _ScheduleSectionState();
}

class _ScheduleSectionState extends State<ScheduleSection> {
  int _dayIndex = 0;
  String? _selectedSlot;

  @override
  void didUpdateWidget(covariant ScheduleSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    // dacă s-au schimbat detaliile (alt doctor / alt fetch), resetează selecțiile
    if (oldWidget.details.id != widget.details.id) {
      _dayIndex = 0;
      _selectedSlot = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.details;

    // guard când nu avem filtre/sloturi încă
    if (d.timeFilters.isEmpty) {
      return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFE2E8F0)),
          borderRadius: BorderRadius.circular(14),
        ),
        padding: const EdgeInsets.all(16),
        child: const Text('No schedule available'),
      );
    }

    // protecție index (în caz că vin mai puține zile decât era selectat)
    if (_dayIndex >= d.timeFilters.length) _dayIndex = 0;

    final dayKey = d.timeFilters[_dayIndex];
    final slots = d.timeSlots[dayKey] ?? const <String>[];

    final hospital = d.hospital; // Map<String, dynamic>
    final hospitalName    = (hospital['name'] ?? '') as String;
    final hospitalAddress = (hospital['address'] ?? '') as String;
    final hospitalWait    = (hospital['wait'] ?? '') as String;
    final moreClinics     = (hospital['moreClinics'] ?? '0').toString();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE2E8F0)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // header de preț
          Container(
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              color: Color(0xFFE2F7F8),
              borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
            ),
            child: Row(
              children: [
                const Text('In-Clinic Appointment', style: TextStyle(fontWeight: FontWeight.w700)),
                const Spacer(),
                Text(
                  '${d.currency} ${d.fee}',
                  style: const TextStyle(color: Color(0xFF06959C), fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),

          // info clinică
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(hospitalName,
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 4),
                      Text(hospitalAddress,
                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w300, color: Colors.black54)),
                      const SizedBox(height: 6),
                      Text(hospitalWait, style: const TextStyle(color: Colors.black45)),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '$moreClinics More clinic',
                  style: const TextStyle(color: Colors.blue),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const Divider(height: 20),

          // tab-uri de zile
          SizedBox(
            height: 30,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              scrollDirection: Axis.horizontal,
              itemCount: d.timeFilters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 20),
              itemBuilder: (_, i) {
                final sel = i == _dayIndex;
                return GestureDetector(
                  onTap: () => setState(() {
                    _dayIndex = i;
                    _selectedSlot = null;
                  }),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        d.timeFilters[i],
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: sel ? Colors.black : Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        height: 2,
                        width: sel ? 36 : 0,
                        color: sel ? Colors.teal : Colors.transparent,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          // slot-uri orare
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: slots.isEmpty
                ? const Text('No slots for this day', textAlign: TextAlign.center)
                : Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final s in slots)
                  ChoiceChip(
                    label: Text(s),
                    selected: _selectedSlot == s,
                    onSelected: (_) => setState(() => _selectedSlot = s),
                    backgroundColor: const Color(0xFFE2F7F8),
                    selectedColor: const Color(0xFFE2F7F8),
                    labelStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF357A7B),
                    ),
                    shape: StadiumBorder(
                      side: BorderSide(
                        color: _selectedSlot == s
                            ? const Color(0xFF9BD9DA)
                            : Colors.transparent,
                        width: 1.5,
                      ),
                    ),
                    showCheckmark: false,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
