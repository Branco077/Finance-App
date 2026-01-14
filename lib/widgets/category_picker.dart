import 'package:flutter/material.dart';
import '../models/category.dart';

class CategoryPicker extends StatelessWidget {
  final String selectedId;
  final ValueChanged<String> onSelected;
  final List<Category> categories;

  const CategoryPicker({
    super.key,
    required this.selectedId,
    required this.onSelected,
    required this.categories,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: categories.map((c) {
        final selected = c.id == selectedId;

        return InkWell(
          onTap: () => onSelected(c.id),
          borderRadius: BorderRadius.circular(18),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: selected ? c.color.withOpacity(0.18) : Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: selected
                    ? c.color.withOpacity(0.35)
                    : Colors.black.withOpacity(0.06),
              ),
              boxShadow: selected
                  ? [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 14,
                        offset: const Offset(0, 10),
                      ),
                    ]
                  : [],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(c.icon, color: c.color, size: 18),
                const SizedBox(width: 8),
                Text(
                  c.name,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: selected
                        ? const Color(0xFF0F3D3A)
                        : const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
