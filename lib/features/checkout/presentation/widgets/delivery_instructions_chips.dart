import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Quick delivery-instruction chips (single-select, visual only).
class DeliveryInstructionsChips extends StatefulWidget {
  const DeliveryInstructionsChips({super.key});

  @override
  State<DeliveryInstructionsChips> createState() =>
      _DeliveryInstructionsChipsState();
}

class _DeliveryInstructionsChipsState
    extends State<DeliveryInstructionsChips> {
  int? _selected;

  static const _options = [
    (icon: Icons.door_front_door_outlined, label: 'Leave at Door'),
    (icon: Icons.phone_in_talk_outlined, label: 'Call on Arrival'),
    (icon: Icons.front_hand_outlined, label: 'Hand to Me'),
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final (index, option) in _options.indexed)
          ChoiceChip(
            avatar: Icon(
              option.icon,
              size: 16,
              color: _selected == index
                  ? Colors.white
                  : AppColors.freshGreen,
            ),
            label: Text(option.label),
            labelStyle: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: _selected == index
                  ? Colors.white
                  : Theme.of(context).textTheme.bodyMedium?.color,
            ),
            selected: _selected == index,
            selectedColor: AppColors.freshGreen,
            checkmarkColor: Colors.white,
            showCheckmark: false,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            onSelected: (value) =>
                setState(() => _selected = value ? index : null),
          ),
      ],
    );
  }
}
