import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:the_crims/core/constants/app_assets.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background imersivo (Reaproveitando o estilo do fundo)
          const _BackgroundLayer(),

          // Conteúdo da Tela
          SafeArea(
            child: Center(
              child: Column(
                children: [
                  const SizedBox(height: 40), // Espaço do topo
                  
                  // Logo Centralizada com Moldura 3D
                  const _Logo3D(),
                  
                  const SizedBox(height: 5), // Espaçamento de 5px (2 + 3)
                  
                  // Botão GANHE DINHEIRO 3D
                  const _MoneyButton3D(),
                  
                  const SizedBox(height: 30),
                  
                  // O restante do formulário de login será adicionado aqui
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MoneyButton3D extends StatefulWidget {
  const _MoneyButton3D();

  @override
  State<_MoneyButton3D> createState() => _MoneyButton3DState();
}

class _MoneyButton3DState extends State<_MoneyButton3D> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: () {
        // Ação do botão
      },
      child: AnimatedScale(
        scale: _isPressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeInOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          width: 142,
          padding: const EdgeInsets.symmetric(vertical: 2.5),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFFD600), Color(0xFFFF8F00)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(4),
            border: const Border(
              bottom: BorderSide(
                color: Color(0xFFE65100),
                width: 4, // Mantém a profundidade fixa
              ),
              right: BorderSide(
                color: Color(0xFFE65100),
                width: 2,
              ),
            ),
            boxShadow: [
              const BoxShadow(
                color: Colors.black54,
                offset: Offset(0, 4), // Mantém a sombra fixa
                blurRadius: 4,
              ),
            ],
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              HugeIcon(
                icon: HugeIcons.strokeRoundedMoneyBag01,
                color: Colors.white,
                size: 16,
              ),
              SizedBox(width: 6),
              Text(
                'GANHE DINHEIRO!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.5,
                  shadows: [
                    Shadow(color: Colors.black45, offset: Offset(1, 1), blurRadius: 1),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Logo3D extends StatelessWidget {
  const _Logo3D();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFD32F2F), // Vermelho principal
          width: 3,
        ),
        boxShadow: [
          // Sombra de profundidade (3D - Lado Escuro)
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.9),
            offset: const Offset(4, 4),
            blurRadius: 6,
          ),
          // Sombra de realce (Brilho metálico - Lado Claro)
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.2),
            offset: const Offset(-2, -2),
            blurRadius: 2,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          AppAssets.logo,
          width: 120,
          height: 120,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

class _BackgroundLayer extends StatelessWidget {
  const _BackgroundLayer();

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: OverflowBox(
        minWidth: 0.0,
        minHeight: 0.0,
        maxWidth: double.infinity,
        maxHeight: double.infinity,
        child: Image.asset(
          AppAssets.background,
          fit: BoxFit.cover,
          width: MediaQuery.of(context).size.width + 4,
          height: MediaQuery.of(context).size.height,
          alignment: Alignment.center,
        ),
      ),
    );
  }
}
