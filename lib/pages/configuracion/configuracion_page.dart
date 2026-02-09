import 'package:flutter/material.dart';

import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/helpers/constants.dart';

/// Página de Configuración del Sistema
/// Parámetros: General, Recibo, Escáner
class ConfiguracionPage extends StatefulWidget {
  const ConfiguracionPage({super.key});

  @override
  State<ConfiguracionPage> createState() => _ConfiguracionPageState();
}

class _ConfiguracionPageState extends State<ConfiguracionPage> {
  // General settings (read-only)
  final String _storeName = 'CBLuna Demo Store';
  final String _currency = 'USD';
  final double _taxRate = 16.0;
  
  // Receipt settings
  bool _printAfterSale = true;
  bool _includeLogo = true;
  final TextEditingController _footerMessageController = TextEditingController(
    text: 'Gracias por su compra. ¡Vuelva pronto!',
  );
  
  // Scanner settings
  bool _autoAddToCart = true;
  bool _beepOnScan = true;
  bool _vibrateOnScan = true;

  @override
  void dispose() {
    _footerMessageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < mobileSize;

    return Scaffold(
      backgroundColor: theme.background,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Page Title
            Text(
              'Configuración del Sistema',
              style: TextStyle(
                fontSize: isMobile ? 24 : 28,
                fontWeight: FontWeight.bold,
                color: theme.textPrimary,
              ),
            ),
            
            const SizedBox(height: 8),
            
            Text(
              'Parámetros generales, recibo y escáner',
              style: TextStyle(
                fontSize: 14,
                color: theme.textSecondary,
              ),
            ),
            
            const SizedBox(height: 24),
            
            // General Section
            _buildSection(
              theme: theme,
              title: 'General',
              icon: Icons.store,
              color: theme.primary,
              children: [
                _buildReadOnlyField(
                  theme: theme,
                  label: 'Nombre de la Tienda',
                  value: _storeName,
                  icon: Icons.storefront,
                ),
                
                const SizedBox(height: 16),
                
                _buildReadOnlyField(
                  theme: theme,
                  label: 'Moneda',
                  value: _currency,
                  icon: Icons.attach_money,
                ),
                
                const SizedBox(height: 16),
                
                _buildReadOnlyField(
                  theme: theme,
                  label: 'Tasa de IVA',
                  value: '${_taxRate.toStringAsFixed(2)}%',
                  icon: Icons.percent,
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Receipt Section
            _buildSection(
              theme: theme,
              title: 'Recibo',
              icon: Icons.receipt_long,
              color: theme.success,
              children: [
                _buildToggleField(
                  theme: theme,
                  label: 'Imprimir después de la venta',
                  value: _printAfterSale,
                  onChanged: (value) {
                    setState(() {
                      _printAfterSale = value;
                    });
                  },
                ),
                
                const SizedBox(height: 16),
                
                _buildToggleField(
                  theme: theme,
                  label: 'Incluir logo en el recibo',
                  value: _includeLogo,
                  onChanged: (value) {
                    setState(() {
                      _includeLogo = value;
                    });
                  },
                ),
                
                const SizedBox(height: 16),
                
                _buildTextAreaField(
                  theme: theme,
                  label: 'Mensaje del pie de página',
                  controller: _footerMessageController,
                  icon: Icons.message,
                  maxLines: 3,
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Scanner Section
            _buildSection(
              theme: theme,
              title: 'Escáner',
              icon: Icons.qr_code_scanner,
              color: theme.accent,
              children: [
                _buildToggleField(
                  theme: theme,
                  label: 'Agregar automáticamente al carrito',
                  value: _autoAddToCart,
                  onChanged: (value) {
                    setState(() {
                      _autoAddToCart = value;
                    });
                  },
                ),
                
                const SizedBox(height: 16),
                
                _buildToggleField(
                  theme: theme,
                  label: 'Beep al escanear',
                  value: _beepOnScan,
                  onChanged: (value) {
                    setState(() {
                      _beepOnScan = value;
                    });
                  },
                ),
                
                const SizedBox(height: 16),
                
                _buildToggleField(
                  theme: theme,
                  label: 'Vibrar al escanear (móvil)',
                  value: _vibrateOnScan,
                  onChanged: (value) {
                    setState(() {
                      _vibrateOnScan = value;
                    });
                  },
                ),
              ],
            ),
            
            const SizedBox(height: 32),
            
            // Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  _showSaveDialog(theme);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Guardar Configuración',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Info Note
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.accent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: theme.accent.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: theme.accent,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Nota: Esta es una aplicación demo. Los cambios no se guardarán permanentemente.',
                      style: TextStyle(
                        fontSize: 13,
                        color: theme.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required AppThemeExtension theme,
    required String title,
    required IconData icon,
    required Color color,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: theme.textPrimary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: theme.textPrimary,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 20),
          
          // Section Content
          ...children,
        ],
      ),
    );
  }

  Widget _buildReadOnlyField({
    required AppThemeExtension theme,
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: theme.textSecondary,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: theme.background,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: theme.border, width: 1),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: theme.textDisabled,
                size: 20,
              ),
              const SizedBox(width: 12),
              Text(
                value,
                style: TextStyle(
                  fontSize: 15,
                  color: theme.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildToggleField({
    required AppThemeExtension theme,
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: theme.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.border, width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: theme.textPrimary,
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: theme.success,
          ),
        ],
      ),
    );
  }

  Widget _buildTextAreaField({
    required AppThemeExtension theme,
    required String label,
    required TextEditingController controller,
    required IconData icon,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: theme.textSecondary,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          style: TextStyle(
            fontSize: 15,
            color: theme.textPrimary,
          ),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: theme.textSecondary),
            filled: true,
            fillColor: theme.background,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: theme.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: theme.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: theme.primary, width: 2),
            ),
          ),
        ),
      ],
    );
  }

  void _showSaveDialog(AppThemeExtension theme) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: theme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: Row(
          children: [
            Icon(
              Icons.check_circle,
              color: theme.success,
              size: 28,
            ),
            const SizedBox(width: 12),
            Text(
              'Configuración Guardada',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: theme.textPrimary,
              ),
            ),
          ],
        ),
        content: Text(
          'Los cambios se han guardado temporalmente durante esta sesión de demostración.',
          style: TextStyle(
            fontSize: 14,
            color: theme.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text(
              'Aceptar',
              style: TextStyle(
                color: theme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
