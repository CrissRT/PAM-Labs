import 'package:flutter/material.dart';

class AppointmentTabs extends StatefulWidget {
  const AppointmentTabs({super.key});

  @override
  State<AppointmentTabs> createState() => _AppointmentTabsState();
}

class _AppointmentTabsState extends State<AppointmentTabs> {
  int _tabIndex = 0;
  final tabs = const ['Info', 'History', 'Review'];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0x1F767680)),
        borderRadius: BorderRadius.circular(9.91),
      ),
      child: Row(
        children: List.generate(tabs.length, (i) {
          final selected = i == _tabIndex;
          return Expanded(
            child: InkWell(
              onTap: () => setState(() => _tabIndex = i),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 7),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ?  Colors.white : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.horizontal(
                    left: i == 0 ? const Radius.circular(9.91) : Radius.zero,
                    right: i == tabs.length - 1 ? const Radius.circular(12) : Radius.zero,
                  ),
                ),
                child: Text(
                  tabs[i],
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: selected ? Colors.black : Colors.black54,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
