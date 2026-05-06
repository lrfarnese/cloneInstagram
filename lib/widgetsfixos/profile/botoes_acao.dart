import 'package:flutter/cupertino.dart';

class BotoesAcao extends StatelessWidget {
  const BotoesAcao({super.key});

  Widget _botao(String rotulo, VoidCallback aoTocar) {
    return Expanded(
      child: GestureDetector(
        onTap: aoTocar,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 7),
          decoration: BoxDecoration(
            color: const Color(0xFFEFEFEF),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Text(
            rotulo,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: CupertinoColors.label,
            ),
          ),
        ),
      ),
    );
  }

  Widget _botaoIcone(IconData icone, VoidCallback aoTocar) {
    return GestureDetector(
      onTap: aoTocar,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFEFEFEF),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icone, size: 18, color: CupertinoColors.label),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          _botao('Editar perfil', () {}),
          const SizedBox(width: 8),
          _botao('Compartilhar perfil', () {}),
          const SizedBox(width: 8),
          _botaoIcone(CupertinoIcons.person_add, () {}),
        ],
      ),
    );
  }
}