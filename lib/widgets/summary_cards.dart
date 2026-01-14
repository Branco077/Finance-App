import 'package:flutter/material.dart';

class SummaryCards extends StatelessWidget {
  final double income;
  final double expense;

  const SummaryCards({
    super.key,
    required this.income,
    required this.expense,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _MiniCard(
            title: 'Entrada',
            value: income,
            tint: const Color(0xFF4FBDBA),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _MiniCard(
            title: 'Saída',
            value: expense,
            tint: const Color(0xFF10B981),
          ),
        ),
      ],
    );
  }
}

class _MiniCard extends StatelessWidget {
  final String title;
  final double value;
  final Color tint;

  const _MiniCard({
    required this.title,
    required this.value,
    required this.tint,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  decoration: BoxDecoration(
    color: Colors.white.withOpacity(0.95),
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.08),
        blurRadius: 24,
        offset: const Offset(0, 14),
      ),
    ],
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: TextStyle(
          color: tint,
          fontWeight: FontWeight.w700,
          fontSize: 13,
        ),
      ),
      const SizedBox(height: 6),
      Text(
        'R\$ ${value.toStringAsFixed(2)}',
        style: const TextStyle(
          fontWeight: FontWeight.w800,
          fontSize: 16,
          color: Color(0xFF1F2937),
        ),
      ),
    ],
  ),
);
  }
}
