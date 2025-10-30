import 'package:flutter/material.dart';
// import '../../../data/repos/doctor_fake_repo.dart'; // ❌ nu aici
import '../../../data/models/doctor_details.dart';      // ✅ model

class DoctorHeader extends StatelessWidget {
  final DoctorDetails details;
  const DoctorHeader({super.key, required this.details});

  @override
  Widget build(BuildContext context) {
    final avatar = details.avatar.trim();

    ImageProvider? avatarProvider;
    if (avatar.isEmpty) {
      avatarProvider = const AssetImage('assets/images/doctor_placeholder.png');
    } else if (avatar.startsWith('http')) {
      avatarProvider = NetworkImage(avatar);
    } else {
      avatarProvider = AssetImage(avatar);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: const Color(0xFFE2E8F0),
              backgroundImage: avatarProvider,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(details.name,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(
                    details.speciality,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF357A7B),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Text(details.degree, style: const TextStyle(color: Colors.black54)),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        IntrinsicHeight(
          child: Row(
            children: [
              Expanded(
                child: _StatItem(
                  icon: Icons.star_rounded,
                  iconColor: const Color(0xFFFFB020),
                  value: details.rating.toStringAsFixed(1), // ⭐ din model
                  label: 'Rating & Review',
                ),
              ),
              const VerticalDivider(width: 24, thickness: 1, color: Color(0xFFE6E8EC)),
              Expanded(
                child: _StatItem(
                  icon: Icons.work_outline,
                  iconColor: const Color(0xFF9AD5CF),
                  value: '${details.yearsOfWork}',          // ani din model
                  label: 'Years of work',
                ),
              ),
              const VerticalDivider(width: 24, thickness: 1, color: Color(0xFFE6E8EC)),
              Expanded(
                child: _StatItem(
                  icon: Icons.groups_outlined,
                  iconColor: const Color(0xFF9AD5CF),
                  value: '${details.patients}',             // pacienți din model
                  label: 'No. of patients',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  const _StatItem({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(icon, size: 16, color: iconColor),
                const SizedBox(width: 8),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF111827),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                height: 1.1,
                color: Color(0xFF9AA3AF),
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
