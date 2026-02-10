import 'package:flutter/material.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';

/// Simulador de cámara con animación de escaneo y visualización de código
class CameraSimulator extends StatefulWidget {
  final bool isScanning;
  final String codeType; // 'barcode' | 'qr'
  final String? lastScannedCode;

  const CameraSimulator({
    super.key,
    required this.isScanning,
    this.codeType = 'barcode',
    this.lastScannedCode,
  });

  @override
  State<CameraSimulator> createState() => _CameraSimulatorState();
}

class _CameraSimulatorState extends State<CameraSimulator>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scanLineAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _scanLineAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final isMobile = MediaQuery.of(context).size.width <= 768;

    return Container(
      height: isMobile ? 300 : 450,
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border, width: 2),
        boxShadow: [
          BoxShadow(
            color: theme.textPrimary.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Stack(
          children: [
            // Fondo con patrón de grid
            _buildGridPattern(theme),

            // Icono central o barcode
            Center(
              child: widget.lastScannedCode != null
                  ? _buildBarcodeDisplay(
                      theme, widget.codeType, widget.lastScannedCode!)
                  : Icon(
                      widget.codeType == 'qr'
                          ? Icons.qr_code_2_rounded
                          : Icons.barcode_reader,
                      size: isMobile ? 80 : 120,
                      color: widget.isScanning
                          ? theme.primary.withValues(alpha: 0.3)
                          : theme.textDisabled.withValues(alpha: 0.3),
                    ),
            ),

            // Línea de escaneo animada
            if (widget.isScanning)
              AnimatedBuilder(
                animation: _scanLineAnimation,
                builder: (context, child) {
                  return Positioned(
                    top:
                        _scanLineAnimation.value * (isMobile ? 300 : 450) * 0.8,
                    left: 20,
                    right: 20,
                    child: Container(
                      height: 3,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            theme.success,
                            Colors.transparent,
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: theme.success.withValues(alpha: 0.5),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

            // Marco de enfoque
            _buildFrameCorners(theme, isMobile),

            // Estado de escaneo
            if (widget.isScanning)
              Positioned(
                bottom: 16,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          theme.success,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Escaneando...',
                      style: TextStyle(
                        color: theme.success,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              )
            else
              Positioned(
                bottom: 16,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    widget.codeType == 'qr'
                        ? 'Listo para escanear código QR'
                        : 'Listo para escanear código de barras',
                    style: TextStyle(
                      color: theme.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridPattern(AppThemeExtension theme) {
    return CustomPaint(
      painter: _GridPatternPainter(
        color: theme.border.withValues(alpha: 0.3),
      ),
      child: Container(),
    );
  }

  Widget _buildBarcodeDisplay(
    AppThemeExtension theme,
    String codeType,
    String code,
  ) {
    if (codeType == 'qr') {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // QR Code - Patrón visual realista
          Container(
            width: 280,
            height: 280,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: theme.border,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: theme.textPrimary.withValues(alpha: 0.15),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: CustomPaint(
              painter: QRPatternPainter(code),
              size: const Size(280, 280),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: theme.primary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              code,
              style: TextStyle(
                color: theme.primary,
                fontSize: 12,
                fontFamily: 'monospace',
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      );
    } else {
      // Barcode - Patrón visual realista
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 320,
            height: 160,
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: theme.border,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: theme.textPrimary.withValues(alpha: 0.15),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: CustomPaint(
              painter: BarcodePatternPainter(code),
              size: const Size(320, 160),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: theme.primary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              code,
              style: TextStyle(
                color: theme.primary,
                fontSize: 12,
                fontFamily: 'monospace',
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      );
    }
  }

  Widget _buildFrameCorners(AppThemeExtension theme, bool isMobile) {
    final cornerSize = isMobile ? 40.0 : 60.0;
    final cornerColor = widget.isScanning
        ? theme.success
        : theme.primary.withValues(alpha: 0.5);

    return Stack(
      children: [
        // Top-left
        Positioned(
          top: 30,
          left: 30,
          child: _FrameCorner(
            size: cornerSize,
            color: cornerColor,
            rotation: 0,
          ),
        ),
        // Top-right
        Positioned(
          top: 30,
          right: 30,
          child: _FrameCorner(
            size: cornerSize,
            color: cornerColor,
            rotation: 1.5708, // 90 degrees
          ),
        ),
        // Bottom-left
        Positioned(
          bottom: 30,
          left: 30,
          child: _FrameCorner(
            size: cornerSize,
            color: cornerColor,
            rotation: 4.71239, // 270 degrees
          ),
        ),
        // Bottom-right
        Positioned(
          bottom: 30,
          right: 30,
          child: _FrameCorner(
            size: cornerSize,
            color: cornerColor,
            rotation: 3.14159, // 180 degrees
          ),
        ),
      ],
    );
  }
}

class _FrameCorner extends StatelessWidget {
  final double size;
  final Color color;
  final double rotation;

  const _FrameCorner({
    required this.size,
    required this.color,
    required this.rotation,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: rotation,
      child: CustomPaint(
        size: Size(size, size),
        painter: _CornerPainter(color: color),
      ),
    );
  }
}

class _CornerPainter extends CustomPainter {
  final Color color;

  _CornerPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    // Línea horizontal
    canvas.drawLine(
      const Offset(0, 0),
      Offset(size.width, 0),
      paint,
    );

    // Línea vertical
    canvas.drawLine(
      const Offset(0, 0),
      Offset(0, size.height),
      paint,
    );
  }

  @override
  bool shouldRepaint(_CornerPainter oldDelegate) => oldDelegate.color != color;
}

class _GridPatternPainter extends CustomPainter {
  final Color color;

  _GridPatternPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    const spacing = 20.0;

    // Líneas verticales
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        paint,
      );
    }

    // Líneas horizontales
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_GridPatternPainter oldDelegate) =>
      oldDelegate.color != color;
}

// Painter para simular un código de barras realista
class BarcodePatternPainter extends CustomPainter {
  final String code;

  BarcodePatternPainter(this.code);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    // Utilizar el código para génerar un patrón pseudoaleatorio
    final codeHash = code.hashCode.abs();

    // Generar barras basadas en el código
    int barCount = 30;
    double barWidth = size.width / barCount;
    double maxHeight = size.height - 10;

    for (int i = 0; i < barCount; i++) {
      final charCode = (codeHash + i) % 256;
      final barHeight = (charCode / 255) * maxHeight;
      final shouldDrawBar = (charCode % 2) == 0;

      if (shouldDrawBar) {
        final randomFactor =
            ((code.codeUnitAt(i % code.length) + codeHash) % 100) / 100;
        final height = barHeight * (0.7 + randomFactor * 0.3);

        canvas.drawRect(
          Rect.fromLTWH(
            i * barWidth,
            (size.height - height) / 2,
            barWidth - 1,
            height,
          ),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(BarcodePatternPainter oldDelegate) =>
      oldDelegate.code != code;
}

// Painter para simular un código QR realista
class QRPatternPainter extends CustomPainter {
  final String code;

  QRPatternPainter(this.code);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    final gridSize = 7;
    final cellSize = size.width / gridSize;

    // Utilizar el código para generar un patrón pseudoaleatorio
    final codeHash = code.hashCode.abs();

    for (int row = 0; row < gridSize; row++) {
      for (int col = 0; col < gridSize; col++) {
        final charIndex = (row * gridSize + col) % code.length;
        final charCode = code.codeUnitAt(charIndex);
        final randomValue = (charCode + codeHash + row * col) % 2;

        if (randomValue == 0) {
          canvas.drawRect(
            Rect.fromLTWH(
              col * cellSize,
              row * cellSize,
              cellSize - 0.5,
              cellSize - 0.5,
            ),
            paint,
          );
        }
      }
    }

    // Dibujar módulos de posición (esquinas)
    final modulePaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    // Esquina superior izquierda
    for (int i = 0; i <= 2; i++) {
      canvas.drawRect(
        Rect.fromLTWH(
            i * cellSize, i * cellSize, cellSize - 0.5, cellSize - 0.5),
        modulePaint,
      );
      canvas.drawRect(
        Rect.fromLTWH(i * cellSize, 2 * cellSize - i * cellSize, cellSize - 0.5,
            cellSize - 0.5),
        modulePaint,
      );
      canvas.drawRect(
        Rect.fromLTWH(2 * cellSize - i * cellSize, i * cellSize, cellSize - 0.5,
            cellSize - 0.5),
        modulePaint,
      );
    }
  }

  @override
  bool shouldRepaint(QRPatternPainter oldDelegate) => oldDelegate.code != code;
}
