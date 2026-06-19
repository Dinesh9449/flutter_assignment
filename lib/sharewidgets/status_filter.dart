import 'package:flutter/material.dart';

class StatusFilter extends StatelessWidget {
  final String selectedStatus;
  final Function(String) onSelected;

  const StatusFilter({
    super.key,
    required this.selectedStatus,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final statuses = ["All", "Pending", "Confirmed", "Completed"];

    return Wrap(
      spacing: 8,
      children: statuses.map((status) {
        return ChoiceChip(
          label: Text(status),
          selected: selectedStatus == status,
          onSelected: (_) {
            onSelected(status);
          },
        );
      }).toList(),
    );
  }
}
