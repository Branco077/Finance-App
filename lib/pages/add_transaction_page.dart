import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/category.dart';
import '../models/transaction.dart';
import '../widgets/type_selector.dart';
import '../widgets/category_picker.dart';
import '../widgets/form_card.dart';

class AddTransactionPage extends StatefulWidget {
  const AddTransactionPage({super.key});

  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();

  bool _isExpense = true;
  String _categoryId = expenseCategories.first.id;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final amount = double.parse(_amountCtrl.text.replaceAll(',', '.'));

    final category = (_isExpense ? expenseCategories : incomeCategories)
    .firstWhere((c) => c.id == _categoryId);

    final description = _titleCtrl.text.trim();

    final tx = TransactionModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: category.name,
      description: description.isEmpty ? null : description,
      amount: amount,
      isExpense: _isExpense,
      createdAt: DateTime.now(),
      categoryId: _categoryId,
    );


    context.pop<TransactionModel>(tx);
  }

  @override
  Widget build(BuildContext context) {
    final bg = const Color(0xFFEFFAF8);

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        elevation: 0,
        title: const Text('Nova transação'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            children: [
              TypeSelector(
                isExpense: _isExpense,
                onChanged: (v) {
                  setState(() {
                    _isExpense = v;
                    _categoryId = (_isExpense
                        ? expenseCategories
                        : incomeCategories).first.id;
                  });
                },
              ),
              const SizedBox(height: 14),
              Expanded(
                child: SingleChildScrollView(
                  child: FormCard(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Detalhes',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: const Color(0xFF1F2937),
                                ),
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _titleCtrl,
                            textInputAction: TextInputAction.next,
                            decoration: const InputDecoration(
                              labelText: 'Descrição (Opcional)'
                            ),
                            validator: (_) => null,
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _amountCtrl,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            decoration: const InputDecoration(
                              labelText: 'Valor',
                              prefixText: 'R\$ ',
                              hintText: '0,00',
                            ),
                            validator: (v) {
                              final raw = (v ?? '').trim();
                              final parsed = double.tryParse(raw.replaceAll(',', '.'));
                              if (parsed == null || parsed <= 0) return 'Valor inválido';
                              return null;
                            },
                          ),
                          const SizedBox(height: 18),
                          Text(
                            'Category',
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: const Color(0xFF1F2937),
                                ),
                          ),
                          const SizedBox(height: 10),
                          CategoryPicker(
                            categories: _isExpense ? expenseCategories : incomeCategories,
                            selectedId: _categoryId,
                            onSelected: (id) => setState(() => _categoryId = id),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _save,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    backgroundColor: const Color(0xFF4FBDBA),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text(
                    'Salvar',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
