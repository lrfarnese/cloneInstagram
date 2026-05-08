import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CabecalhoPerfil extends StatelessWidget {
  final String urlAvatar;
  final int publicacoes;
  final int seguidores;
  final int seguindo;
  final String nomeExibicao;
  final String bio;
  final String? site;

  const CabecalhoPerfil({
    super.key,
    required this.urlAvatar,
    required this.publicacoes,
    required this.seguidores,
    required this.seguindo,
    required this.nomeExibicao,
    required this.bio,
    this.site,
  });

  // ── Estatística individual ──────────────────────────────────────
  Widget _itemEstatistica(String rotulo, int valor) {
    final texto = valor >= 1000
        ? '${(valor / 1000).toStringAsFixed(1)}K'
        : valor.toString();

    return Column(
      children: [
        Text(
          texto,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: CupertinoColors.label,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          rotulo,
          style: const TextStyle(
            fontSize: 13,
            color: CupertinoColors.label,
          ),
        ),
      ],
    );
  }

  // ── Avatar com borda gradiente ──────────────────────────────────
  Widget _avatar() {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(3),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
          ),
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: CupertinoColors.systemBackground,
            ),
            child: CircleAvatar(
              radius: 42,
              backgroundImage: NetworkImage(urlAvatar),
            ),
          ),
        ),

        // ---- BOTÃO "+" ----
        Positioned(
          bottom: 2,
          right: 2,
          child: Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: Colors.blue,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: const Icon(
              Icons.add,
              color: Colors.white,
              size: 14,
            ),
          ),
        ),
      ],
    );
  }

  // ── Linha de estatísticas ───────────────────────────────────────
  Widget _estatisticas() {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _itemEstatistica('publicações', publicacoes),
          _itemEstatistica('seguidores', seguidores),
          _itemEstatistica('seguindo', seguindo),
        ],
      ),
    );
  }

  // ── Informações textuais ────────────────────────────────────────
  Widget _informacoes() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            nomeExibicao,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 14,
              color: CupertinoColors.label,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            bio,
            style: const TextStyle(
              fontSize: 14,
              color: CupertinoColors.label,
            ),
          ),
          if (site != null) ...[
            const SizedBox(height: 4),
            Text(
              site!,
              style: const TextStyle(
                fontSize: 14,
                color: CupertinoColors.activeBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Linha superior: avatar + stats
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              _avatar(),
              const SizedBox(width: 16),
              _estatisticas(),
            ],
          ),
        ),
        // Bloco de texto: nome, bio, site
        _informacoes(),
        const SizedBox(height: 12),
      ],
    );
  }
}