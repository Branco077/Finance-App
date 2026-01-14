import 'package:flutter/material.dart';

class Category {
  final String id;
  final String name;
  final IconData icon;
  final Color color;

  Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });
}

final expenseCategories = <Category>[
  Category(id: 'food', name: 'Alimentação', icon: Icons.restaurant, color: Color(0xFF4FBDBA)),
  Category(id: 'transport', name: 'Transporte', icon: Icons.directions_car, color: Color(0xFF6EDAD0)),
  Category(id: 'health', name: 'Saúde', icon: Icons.favorite, color: Color(0xFFF87171)),
  Category(id: 'home', name: 'Casa', icon: Icons.home, color: Color(0xFF60A5FA)),
  Category(id: 'other_exp', name: 'Outros', icon: Icons.category, color: Color(0xFF94A3B8)),
];

final incomeCategories = <Category>[
  Category(id: 'salary', name: 'Salário', icon: Icons.work, color: Color(0xFF4FBDBA)),
  Category(id: 'freelance', name: 'Freelance', icon: Icons.laptop, color: Color(0xFF6EDAD0)),
  Category(id: 'investment', name: 'Investimentos', icon: Icons.trending_up, color: Color(0xFF22C55E)),
  Category(id: 'gift', name: 'Presente', icon: Icons.card_giftcard, color: Color(0xFFFB7185)),
  Category(id: 'other_inc', name: 'Outros', icon: Icons.category, color: Color(0xFF94A3B8)),
];

