import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/functions/money_format.dart';

/// Diálogo de pago con calculadora de cambio
class PaymentDialog extends StatefulWidget {
  final double totalAmount;
  final String saleId;

  const PaymentDialog({
    super.key,
    required this.totalAmount,
    required this.saleId,
  });

  @override
  State<PaymentDialog> createState() => _PaymentDialogState();
}

class _PaymentDialogState extends State<PaymentDialog> {
  final TextEditingController _amountController = TextEditingController();
  double _receivedAmount = 0.0;
  double _change = 0.0;
  bool _isValid = false;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _calculateChange(String value) {
    try {
      final amount = double.parse(value.replaceAll(',', ''));
      setState(() {
        _receivedAmount = amount;
        _change = amount - widget.totalAmount;
        _isValid = _change >= 0;
      });
    } catch (e) {
      setState(() {
        _receivedAmount = 0.0;
        _change = 0.0;
        _isValid = false;
      });
    }
  }

  void _addAmount(double amount) {
    final currentAmount = _receivedAmount + amount;
    _amountController.text = currentAmount.toStringAsFixed(2);
    _calculateChange(_amountController.text);
  }

  void _setExactAmount() {
    _amountController.text = widget.totalAmount.toStringAsFixed(2);
    _calculateChange(_amountController.text);
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final isMobile = MediaQuery.of(context).size.width <= 768;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        width: isMobile ? double.infinity : 500,
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: theme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.payments_rounded,
                    color: theme.primary,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Procesar Pago',
                        style: TextStyle(
                          color: theme.textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Ticket #${widget.saleId}',
                        style: TextStyle(
                          color: theme.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Total a pagar
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    theme.primary.withValues(alpha: 0.1),
                    theme.primary.withValues(alpha: 0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: theme.primary.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    'Total a Pagar',
                    style: TextStyle(
                      color: theme.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    moneyFormat(widget.totalAmount),
                    style: TextStyle(
                      color: theme.primary,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Campo de entrada
            TextField(
              controller: _amountController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: theme.textPrimary,
              ),
              decoration: InputDecoration(
                labelText: 'Monto Recibido',
                hintText: '0.00',
                filled: true,
                fillColor: theme.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: theme.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: theme.primary, width: 2),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear_rounded),
                  onPressed: () {
                    _amountController.clear();
                    _calculateChange('0');
                  },
                ),
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
              ],
              onChanged: _calculateChange,
            ),

            const SizedBox(height: 16),

            // Botones rápidos
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _QuickAmountButton(
                  label: 'Exacto',
                  onPressed: _setExactAmount,
                  theme: theme,
                  isPrimary: true,
                ),
                _QuickAmountButton(
                  label: '+\$20',
                  onPressed: () => _addAmount(20),
                  theme: theme,
                ),
                _QuickAmountButton(
                  label: '+\$50',
                  onPressed: () => _addAmount(50),
                  theme: theme,
                ),
                _QuickAmountButton(
                  label: '+\$100',
                  onPressed: () => _addAmount(100),
                  theme: theme,
                ),
                _QuickAmountButton(
                  label: '+\$200',
                  onPressed: () => _addAmount(200),
                  theme: theme,
                ),
                _QuickAmountButton(
                  label: '+\$500',
                  onPressed: () => _addAmount(500),
                  theme: theme,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Cambio a devolver
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _isValid
                    ? theme.success.withValues(alpha: 0.1)
                    : theme.error.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _isValid
                      ? theme.success.withValues(alpha: 0.3)
                      : theme.error.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    _isValid ? 'Cambio a Devolver' : 'Monto Insuficiente',
                    style: TextStyle(
                      color: _isValid ? theme.success : theme.error,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _isValid
                        ? moneyFormat(_change)
                        : moneyFormat(_change.abs()),
                    style: TextStyle(
                      color: _isValid ? theme.success : theme.error,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Botón de confirmar
            ElevatedButton.icon(
              onPressed: _isValid
                  ? () {
                      Navigator.of(context).pop({
                        'received': _receivedAmount,
                        'change': _change,
                        'confirmed': true,
                      });
                    }
                  : null,
              icon: const Icon(Icons.check_circle_rounded, size: 22),
              label: const Text('Confirmar Pago'),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.success,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAmountButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final AppThemeExtension theme;
  final bool isPrimary;

  const _QuickAmountButton({
    required this.label,
    required this.onPressed,
    required this.theme,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        backgroundColor:
            isPrimary ? theme.primary.withValues(alpha: 0.1) : null,
        side: BorderSide(
          color: isPrimary ? theme.primary : theme.border,
          width: isPrimary ? 2 : 1,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isPrimary ? theme.primary : theme.textPrimary,
          fontWeight: isPrimary ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
    );
  }
}
