import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ItemDestaque {
  final String rotulo;
  final String urlCapa;

  const ItemDestaque({required this.rotulo, required this.urlCapa});
}

class Destaques extends StatelessWidget {
  final List<ItemDestaque> itens;

  const Destaques({super.key, required this.itens});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: itens.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final item = itens[index];
          return Column(
            children: [
              Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFDBDBDB),
                    width: 1.5,
                  ),
                ),
                child: CircleAvatar(
                  radius: 32,
                  backgroundImage: NetworkImage(item.urlCapa),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                item.rotulo,
                style: const TextStyle(fontSize: 12),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          );
        },
      ),
    );
  }
}