import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class ToggleRow extends StatelessWidget {
  const ToggleRow({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const Spacer(),
        Switch(
          value: value,
          activeColor: Colors.black,
          activeTrackColor: AppColors.neonGreen,
          inactiveThumbColor: AppColors.textSecondary,
          inactiveTrackColor: AppColors.surface,
          onChanged: onChanged,
        ),
      ],
    );
  }
}

