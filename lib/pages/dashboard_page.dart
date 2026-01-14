import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/category.dart';
import '../models/transaction.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/summary_cards.dart';
import '../widgets/transaction_tile.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});


  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final List<TransactionModel> _transactions = [];
  String _filterCategoryId = '_all';
  static const String _all = 'all';

 List<TransactionModel> get _filtered {
  if (_filterCategoryId == _all) return _transactions;

  return _transactions
      .where((t) => t.categoryId == _filterCategoryId)
      .toList();
}

  double get _income {
    double total = 0;
    for (final t in _transactions) {
      if (!t.isExpense) total += t.amount;
    }
    return total;
  }

  double get _expense {
    double total = 0;
    for (final t in _transactions) {
      if (t.isExpense) total += t.amount;
    }
    return total;
  }

  double get _balance => _income - _expense;

  Category _categoryById(String id) =>
      expenseCategories.firstWhere((c) => c.id == id, orElse: () => expenseCategories.last);

  Future<void> _goToAdd() async {
    final result = await context.push<TransactionModel>('/add');
    if (result == null) return;

    setState(() {
      _transactions.insert(0, result);
      _filterCategoryId = _all; // volta para "Todas"
    });
  }


  void _deleteTx(String id) {
    setState(() => _transactions.removeWhere((t) => t.id == id));
  }

  @override
  Widget build(BuildContext context) {
    final items = _filtered;

    return Scaffold(
      body: SafeArea(
child: Column(
  children: [
    DashboardHeader(
      balance: _balance,
      income: _income,
      expense: _expense,
      onAdd: _goToAdd,
    ),
    const SizedBox(height: 6),
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          'Últimas transações',
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    ),
    const SizedBox(height: 10),
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: _CategoryChips(
        selectedId: _filterCategoryId,
        onSelected: (id) => setState(() => _filterCategoryId = id.trim()),
      ),
    ),
    const SizedBox(height: 12),
    Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: items.isEmpty
            ? _EmptyState(onAdd: _goToAdd, hasAny: _transactions.isNotEmpty)
            : ListView.separated(
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) {
                  final tx = items[i];
                  final cat = _categoryById(tx.categoryId);
                  return TransactionTile(
                    transaction: tx,
                    category: cat,
                    onDelete: () => _deleteTx(tx.id),
                    onEdit: () {},
                  );
                },
              ),
      ),
    ),
  ],
),
      ),
    );
  }
}

class _CategoryChips extends StatelessWidget {
  final String selectedId;
  final ValueChanged<String> onSelected;

  const _CategoryChips({
    required this.selectedId,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final chips = <Widget>[
      ChoiceChip(
        label: const Text('Todas'),
        selected: selectedId == 'all',
        onSelected: (_) => onSelected('all'),
        selectedColor: const Color(0xFF6EDAD0).withOpacity(0.35),
        backgroundColor: Colors.white,
        labelStyle: TextStyle(
          fontWeight: FontWeight.w700,
          color: selectedId == 'Todas' ? const Color(0xFF0F3D3A) : const Color(0xFF6B9E9A),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: Colors.black.withOpacity(0.06)),
        ),
      ),
      ...expenseCategories.map(
        (c) => ChoiceChip(
          label: Text(c.name),
          selected: selectedId == c.id,
          onSelected: (_) => onSelected(c.id),
          selectedColor: const Color(0xFF6EDAD0).withOpacity(0.35),
          backgroundColor: Colors.white,
          labelStyle: TextStyle(
            fontWeight: FontWeight.w700,
            color: selectedId == c.id ? const Color(0xFF0F3D3A) : const Color(0xFF6B9E9A),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: Colors.black.withOpacity(0.06)),
          ),
        ),
      ),
    ];

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: chips.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) => chips[i],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onAdd;
  final bool hasAny;

  const _EmptyState({
    required this.onAdd,
    required this.hasAny,
  });

  @override
  Widget build(BuildContext context) {
    final title = hasAny ? 'Nenhuma transação nesse filtro' : 'Nenhuma transação ainda';
    final subtitle = hasAny
        ? 'Selecione "Todas" para ver tudo ou escolha outra categoria'
        : 'Toque no + para adicionar sua primeira transação';

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 18,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: const Icon(
              Icons.receipt_long,
              size: 34,
              color: Color(0xFF4FBDBA),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),
          ElevatedButton(
            onPressed: onAdd,
            child: const Text('Adicionar agora'),
          ),
        ],
      ),
    );
  }
}
