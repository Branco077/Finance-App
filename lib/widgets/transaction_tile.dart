import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/transaction.dart';

class TransactionTile extends StatelessWidget {
  final TransactionModel transaction;
  final Category category;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const TransactionTile({
    super.key,
    required this.transaction,
    required this.category,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final color = transaction.isExpense ? Colors.red : Colors.green;
    final sign = transaction.isExpense ? '-' : '+';

    final date =
        '${transaction.createdAt.day.toString().padLeft(2, '0')}/${transaction.createdAt.month.toString().padLeft(2, '0')}';

    final desc = (transaction.description ?? '').trim();
    final subtitleText = desc.isEmpty ? 'Sem descrição' : desc;

    return Dismissible(
      key: ValueKey(transaction.id),
      background: const _ActionBackground(
        icon: Icons.edit,
        label: 'Editar',
        alignment: Alignment.centerLeft,
      ),
      secondaryBackground: const _ActionBackground(
        icon: Icons.delete,
        label: 'Excluir',
        alignment: Alignment.centerRight,
      ),
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          onEdit();
          return false;
        }
        onDelete();
        return true;
      },
      child: Card(
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: category.color.withOpacity(0.18),
            child: Icon(category.icon, color: category.color),
          ),
          title: Text(
            transaction.title,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 2),
              Text(
                subtitleText,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black.withOpacity(0.55),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                date,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.black.withOpacity(0.35),
                ),
              ),
            ],
          ),
          trailing: Text(
            '$sign R\$ ${transaction.amount.toStringAsFixed(2)}',
            style: TextStyle(color: color, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}

class _ActionBackground extends StatelessWidget {
  final IconData icon;
  final String label;
  final Alignment alignment;

  const _ActionBackground({
    required this.icon,
    required this.label,
    required this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment:
            alignment == Alignment.centerLeft ? MainAxisAlignment.start : MainAxisAlignment.end,
        children: [
          Icon(icon),
          const SizedBox(width: 8),
          Text(label),
        ],
      ),
    );
  }
}
