import 'package:flutter/cupertino.dart';

class BarraAbas extends StatefulWidget {
  final ValueChanged<int> aoMudarAba;

  const BarraAbas({super.key, required this.aoMudarAba});

  @override
  State<BarraAbas> createState() => _BarraAbasState();
}

class _BarraAbasState extends State<BarraAbas> {
  int _abaSelecionada = 0;

  final _abas = const [
    CupertinoIcons.square_grid_3x2_fill,
    CupertinoIcons.play_rectangle,
    CupertinoIcons.person_crop_square,
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(_abas.length, (index) {
        final selecionada = _abaSelecionada == index;
        return Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() => _abaSelecionada = index);
              widget.aoMudarAba(index);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: selecionada
                        ? CupertinoColors.label
                        : CupertinoColors.separator,
                    width: selecionada ? 1.5 : 0.5,
                  ),
                ),
              ),
              child: Icon(
                _abas[index],
                size: 24,
                color: selecionada
                    ? CupertinoColors.label
                    : CupertinoColors.secondaryLabel,
              ),
            ),
          ),
        );
      }),
    );
  }
}