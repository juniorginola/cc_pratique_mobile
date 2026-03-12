// pages/widgets/glass_card.dart
import 'dart:ui';

import 'package:flutter/material.dart';

/// Widget de base pour toutes les cartes avec effet glassmorphism
/// (verre dépoli, blur, bordure légère, ombre douce)
class GlassCard extends StatelessWidget {
  final double? width;
  final double? height;
  final Widget child;
  final double borderRadius;
  final double blurSigma; // force du flou (plus grand = plus dépoli)

  const GlassCard({
    super.key,
    this.width,
    this.height,
    required this.child,
    this.borderRadius = 24,
    this.blurSigma = 15,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            // Gradient très léger pour donner de la profondeur au verre
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.10),
                Colors.white.withOpacity(0.05),
              ],
            ),
            // Bordure semi-transparente pour accentuer l'effet verre
            border: Border.all(
              color: Colors.white.withOpacity(0.18),
              width: 1.2,
            ),
            borderRadius: BorderRadius.circular(borderRadius),
            // Ombre douce pour que ça "flotte" un peu
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 20,
                spreadRadius: 2,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}
