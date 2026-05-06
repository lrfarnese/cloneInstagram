import 'package:flutter/cupertino.dart';

class GradePublicacoes extends StatelessWidget {
  final List<String> urlsImagens;

  const GradePublicacoes({super.key, required this.urlsImagens});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
      ),
      itemCount: urlsImagens.length,
      itemBuilder: (context, index) {
        return Image.network(
          urlsImagens[index],
          fit: BoxFit.cover,
        );
      },
    );
  }
}