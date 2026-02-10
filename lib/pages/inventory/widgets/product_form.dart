import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/models/models.dart';
import 'package:lector_codigos_barra_demo/providers/providers.dart';
import 'package:lector_codigos_barra_demo/helpers/constants.dart';

/// Formulario para crear o editar un producto
/// Dialog modal con validación de campos
class ProductForm extends StatefulWidget {
  final Product? product; // null = crear nuevo, != null = editar

  const ProductForm({
    super.key,
    this.product,
  });

  @override
  State<ProductForm> createState() => _ProductFormState();
}

class _ProductFormState extends State<ProductForm> {
  final _formKey = GlobalKey<FormState>();
  final _uuid = const Uuid();

  // Controladores
  late TextEditingController _codeController;
  late TextEditingController _nameController;
  late TextEditingController _priceController;
  late TextEditingController _stockController;
  late TextEditingController _brandController;
  late TextEditingController _descriptionController;

  // Valores seleccionados
  String _selectedCategory = ProductCategories.bebidas;
  String _selectedCodeType = 'barcode';
  String _selectedUnit = ProductUnits.pieza;

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    // Inicializar controladores
    final product = widget.product;

    _codeController = TextEditingController(text: product?.code ?? '');
    _nameController = TextEditingController(text: product?.name ?? '');
    _priceController = TextEditingController(
      text: product?.price.toStringAsFixed(2) ?? '',
    );
    _stockController = TextEditingController(
      text: product?.stock.toString() ?? '',
    );
    _brandController = TextEditingController(text: product?.brand ?? '');
    _descriptionController = TextEditingController(
      text: product?.description ?? '',
    );

    // Valores iniciales
    if (product != null) {
      _selectedCategory = product.category;
      _selectedCodeType = product.codeType;
      _selectedUnit = product.unit;
    }
  }

  @override
  void dispose() {
    _codeController.dispose();
    _nameController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    _brandController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final isEditing = widget.product != null;
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Dialog(
      backgroundColor: theme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      insetPadding: isMobile
          ? const EdgeInsets.symmetric(horizontal: 16, vertical: 24)
          : const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: isMobile ? double.infinity : 600,
          maxHeight:
              MediaQuery.of(context).size.height * (isMobile ? 0.9 : 0.85),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: EdgeInsets.all(isMobile ? 16 : 20),
              decoration: BoxDecoration(
                color: theme.primary.withOpacity(0.05),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                border: Border(
                  bottom: BorderSide(color: theme.border),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    isEditing ? Icons.edit_rounded : Icons.add_box_rounded,
                    color: theme.primary,
                    size: isMobile ? 24 : 28,
                  ),
                  SizedBox(width: isMobile ? 8 : 12),
                  Expanded(
                    child: Text(
                      isEditing ? 'Editar Producto' : 'Nuevo Producto',
                      style: TextStyle(
                        color: theme.textPrimary,
                        fontSize: isMobile ? 18 : 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(Icons.close, color: theme.textSecondary),
                  ),
                ],
              ),
            ),

            // Formulario
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(isMobile ? 16 : 20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Código
                      _buildLabel('Código de Barras / QR*', theme),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _codeController,
                              decoration: InputDecoration(
                                hintText: 'Ej: 7501234567890',
                                prefixIcon: Icon(
                                  _selectedCodeType == 'barcode'
                                      ? Icons.barcode_reader
                                      : Icons.qr_code_2_rounded,
                                  color: theme.primary,
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'El código es obligatorio';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          // Tipo de código
                          DropdownButton<String>(
                            value: _selectedCodeType,
                            items: [
                              DropdownMenuItem(
                                value: 'barcode',
                                child: Row(
                                  children: [
                                    const Icon(Icons.barcode_reader, size: 20),
                                    const SizedBox(width: 8),
                                    Text('Barcode',
                                        style: TextStyle(
                                            color: theme.textPrimary)),
                                  ],
                                ),
                              ),
                              DropdownMenuItem(
                                value: 'qr',
                                child: Row(
                                  children: [
                                    const Icon(Icons.qr_code_2_rounded,
                                        size: 20),
                                    const SizedBox(width: 8),
                                    Text('QR',
                                        style: TextStyle(
                                            color: theme.textPrimary)),
                                  ],
                                ),
                              ),
                            ],
                            onChanged: (value) {
                              if (value != null) {
                                setState(() => _selectedCodeType = value);
                              }
                            },
                            underline: Container(),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Nombre del producto
                      _buildLabel('Nombre del Producto*', theme),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          hintText: 'Ej: Coca-Cola Original 600ml',
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'El nombre es obligatorio';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      // Marca
                      _buildLabel('Marca', theme),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _brandController,
                        decoration: const InputDecoration(
                          hintText: 'Ej: Coca-Cola',
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Categoría
                      _buildLabel('Categoría*', theme),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: _selectedCategory,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.category_rounded,
                              color: theme.primary),
                        ),
                        items: ProductCategories.all.map((category) {
                          return DropdownMenuItem(
                            value: category,
                            child: Text(category),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _selectedCategory = value);
                          }
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Selecciona una categoría';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      // Precio y Stock (fila)
                      Row(
                        children: [
                          // Precio
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('Precio (USD)*', theme),
                                const SizedBox(height: 8),
                                TextFormField(
                                  controller: _priceController,
                                  decoration: InputDecoration(
                                    hintText: '0.00',
                                    prefixIcon: Icon(Icons.attach_money,
                                        color: theme.success),
                                  ),
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                          decimal: true),
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(
                                        RegExp(r'^\d+\.?\d{0,2}')),
                                  ],
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'Requerido';
                                    }
                                    final price = double.tryParse(value);
                                    if (price == null || price <= 0) {
                                      return 'Precio inválido';
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 12),

                          // Stock
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('Stock*', theme),
                                const SizedBox(height: 8),
                                TextFormField(
                                  controller: _stockController,
                                  decoration: InputDecoration(
                                    hintText: '0',
                                    prefixIcon: Icon(Icons.inventory_2_outlined,
                                        color: theme.warning),
                                  ),
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'Requerido';
                                    }
                                    final stock = int.tryParse(value);
                                    if (stock == null || stock < 0) {
                                      return 'Stock inválido';
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Unidad
                      _buildLabel('Unidad de Medida*', theme),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: _selectedUnit,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.straighten_rounded,
                              color: theme.accent),
                        ),
                        items: ProductUnits.all.map((unit) {
                          return DropdownMenuItem(
                            value: unit,
                            child: Text(unit),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _selectedUnit = value);
                          }
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Selecciona una unidad';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      // Descripción
                      _buildLabel('Descripción', theme),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _descriptionController,
                        decoration: const InputDecoration(
                          hintText: 'Descripción opcional del producto',
                        ),
                        maxLines: 3,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Footer con botones
            Container(
              padding: EdgeInsets.all(isMobile ? 16 : 20),
              decoration: BoxDecoration(
                color: theme.background,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
                border: Border(
                  top: BorderSide(color: theme.border),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Cancelar
                  OutlinedButton(
                    onPressed:
                        _isLoading ? null : () => Navigator.of(context).pop(),
                    child: Text(isMobile ? 'Cancelar' : 'Cancelar'),
                  ),

                  SizedBox(width: isMobile ? 8 : 12),

                  // Guardar
                  ElevatedButton(
                    onPressed: _isLoading ? null : _handleSave,
                    child: _isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(isEditing
                            ? (isMobile ? 'Guardar' : 'Guardar Cambios')
                            : (isMobile ? 'Crear' : 'Crear Producto')),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Label personalizado para campos
  Widget _buildLabel(String text, AppThemeExtension theme) {
    return Text(
      text,
      style: TextStyle(
        color: theme.textPrimary,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  /// Manejar guardado
  void _handleSave() async {
    if (!_formKey.currentState!.validate()) return;

    final inventoryProvider = context.read<InventoryProvider>();
    final theme = AppTheme.of(context);

    setState(() => _isLoading = true);

    try {
      // Construir producto
      final product = Product(
        id: widget.product?.id ?? _uuid.v4(),
        code: _codeController.text.trim(),
        name: _nameController.text.trim(),
        category: _selectedCategory,
        price: double.parse(_priceController.text.trim()),
        stock: int.parse(_stockController.text.trim()),
        codeType: _selectedCodeType,
        brand: _brandController.text.trim().isEmpty
            ? null
            : _brandController.text.trim(),
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        unit: _selectedUnit,
      );

      // Simular delay de red
      await Future.delayed(const Duration(milliseconds: 500));

      // Crear o actualizar
      if (widget.product == null) {
        inventoryProvider.addProduct(product);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  Icon(Icons.check_circle_rounded, color: theme.success),
                  const SizedBox(width: 12),
                  const Text('Producto creado exitosamente'),
                ],
              ),
              backgroundColor: theme.surface,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      } else {
        inventoryProvider.updateProduct(product);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  Icon(Icons.check_circle_rounded, color: theme.success),
                  const SizedBox(width: 12),
                  const Text('Producto actualizado exitosamente'),
                ],
              ),
              backgroundColor: theme.surface,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }

      if (mounted) {
        Navigator.of(context).pop(true); // Retornar true = éxito
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.error_rounded, color: theme.error),
                const SizedBox(width: 12),
                Expanded(
                  child: Text('Error: ${e.toString()}'),
                ),
              ],
            ),
            backgroundColor: theme.surface,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
}
