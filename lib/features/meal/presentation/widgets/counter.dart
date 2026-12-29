import 'package:flutter/material.dart';
import 'package:slyce/shared/app_colors.dart';

class Counter extends StatelessWidget {
  
  final int value;
  final int min;
  final ValueChanged<int> onChanged;

  const new({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 1,
  });

  void _decrement() {
    if (value > min) onChanged(value - 1);
  }

  void _increment() => onChanged(value + 1);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.outlineGrey),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.outlineGrey),
            ),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.remove, size: 16, color: AppColors.charcoal),
              onPressed: value > min ? _decrement : null,
            ),
          ),
          SizedBox(
            width: 28,
            child: Text(
              '$value',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.charcoal,
              ),
            ),
          ),
          Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.green,
            ),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.add, size: 16, color: AppColors.cream),
              onPressed: _increment,
            ),
          ),
        ],
      ),
    );
  }
}