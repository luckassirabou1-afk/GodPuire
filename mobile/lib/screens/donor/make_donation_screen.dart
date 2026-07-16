import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/category_model.dart';
import '../../providers/donation_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/category_selector.dart';
import 'payment_method_screen.dart';

class MakeDonationScreen extends ConsumerStatefulWidget {
  const MakeDonationScreen({super.key});

  @override
  ConsumerState<MakeDonationScreen> createState() => _MakeDonationScreenState();
}

class _MakeDonationScreenState extends ConsumerState<MakeDonationScreen> {
  final _amountController = TextEditingController();
  DonationCategoryModel? _selectedCategory;

  static const List<int> _quickAmounts = [1000, 2000, 5000, 10000, 25000];

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _continue() {
    final amount = double.tryParse(_amountController.text.replaceAll(' ', ''));
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Entre un montant valide'),
            backgroundColor: Colors.redAccent),
      );
      return;
    }
    if (_selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Choisis une catégorie de don'),
            backgroundColor: Colors.redAccent),
      );
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            PaymentMethodScreen(amount: amount, category: _selectedCategory!),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final categoriesAsync = ref.watch(donationCategoriesProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Faire un don')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Montant',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
              const SizedBox(height: 12),
              TextField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                style:
                    const TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                textAlign: TextAlign.center,
                decoration: const InputDecoration(
                  hintText: '0',
                  suffixText: 'FCFA',
                  suffixStyle:
                      TextStyle(fontSize: 16, color: AppColors.textSecondary),
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: _quickAmounts.map((amount) {
                  return OutlinedButton(
                    onPressed: () => setState(
                        () => _amountController.text = amount.toString()),
                    style: OutlinedButton.styleFrom(
                      minimumSize: Size.zero,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      side: BorderSide(color: Colors.grey.shade300),
                    ),
                    child: Text('$amount'),
                  );
                }).toList(),
              ),
              const SizedBox(height: 32),
              const Text('Catégorie',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
              const SizedBox(height: 12),
              categoriesAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, _) => const Text(
                  'Impossible de charger les catégories.',
                  style: TextStyle(color: Colors.redAccent),
                ),
                data: (categories) => CategorySelector(
                  categories: categories,
                  selected: _selectedCategory,
                  onSelected: (c) => setState(() => _selectedCategory = c),
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: _continue,
                child: const Text('Continuer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
