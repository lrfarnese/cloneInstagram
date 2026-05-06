import 'package:flutter/cupertino.dart';
import 'package:instagramclone/widgetsfixos/profile/barra_abas.dart';
import 'package:instagramclone/widgetsfixos/profile/botoes_acao.dart';
import 'package:instagramclone/widgetsfixos/profile/cabecalho_perfil.dart';
import 'package:instagramclone/widgetsfixos/profile/destaques.dart';
import 'package:instagramclone/widgetsfixos/profile/grade_publicacoes.dart';


class Profile extends StatelessWidget {
  Profile({super.key});

  final List<String> _publicacoes = List.generate(
    5,
        (i) => 'https://picsum.photos/seed/${i + 1}/300/300',
  );

  final List<ItemDestaque> _destaques = const [
    ItemDestaque(rotulo: 'Lucas Bonitão', urlCapa: 'assets/fotodestaque.png'),
    ItemDestaque(rotulo: 'cruzeiro :)',  urlCapa: 'assets/cruzeiro.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.white,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ① Avatar + Estatísticas + Nome + Bio + Site
              CabecalhoPerfil(
                urlAvatar: 'assets/fotoperfil.png',
                publicacoes: 3,
                seguidores: 13,
                seguindo: 180,
                nomeExibicao: 'Lucas Farnese',
                bio: 'Lucas Farnese de pains',
              ),

              // ② Editar perfil / Compartilhar / Sugestões
              const BotoesAcao(),

              // ③ Stories em destaque
              Destaques(itens: _destaques),

              const SizedBox(height: 8),

              // ④ Abas: Grade / Reels / Marcados
              BarraAbas(aoMudarAba: (indice) {}),

              // ⑤ Grade de publicações
              GradePublicacoes(urlsImagens: _publicacoes),

            ],
          ),
        ),
      ),
    );
  }
}