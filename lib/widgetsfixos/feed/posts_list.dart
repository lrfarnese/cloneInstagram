import 'package:flutter/material.dart';

class PostsList extends StatefulWidget {
  const PostsList({super.key});

  @override
  State<StatefulWidget> createState() => _PostlistState();
}

class _PostlistState extends State<PostsList> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView(
        children: [
          _buildPost(
            index: 1,
            username: 'Lucas Farnese',
            location: 'São Paulo, Brasil',
            likes: 123,
            caption: 'Que dia incrível! ',
          ),
          _buildPost(
            index: 2,
            username: 'Lucas Farnese',
            location: 'Rio de Janeiro',
            likes: 456,
            caption: 'Natureza é tudo ',
          ),
          _buildPost(
            index: 3,
            username: 'usuario3',
            location: 'Belo Horizonte',
            likes: 789,
            caption: 'Céu azul demais ',
          ),
          _buildPost(
            index: 4,
            username: 'usuario4',
            location: 'Curitiba',
            likes: 321,
            caption: 'Pôr do sol incrível ',
          ),
          _buildPost(
            index: 5,
            username: 'usuario5',
            location: 'Salvador',
            likes: 654,
            caption: 'Saudade do mar ',
          ),
        ],
      ),
    );
  }

  Widget _buildPost({
    required int index,
    required String username,
    required String location,
    required int likes,
    required String caption,
  }) {
    return Container(
      color: Colors.white,
      margin: EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          //avatar + nome + localização + menu
          Padding(
            padding: EdgeInsets.all(8),
            child: Row(
              children: [

                // Avatar circular
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.grey[300],
                  backgroundImage: AssetImage('fotoperfil.png'),
                ),

                SizedBox(width: 10),

                // Nome e localização
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      username,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      location,
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),

                Spacer(),

                // Menu de 3 pontos
                Icon(Icons.more_horiz),
              ],
            ),
          ),

          // ---- IMAGEM DO POST ----
          Image.network(
            'https://picsum.photos/seed/$index/600/300',
            height: 300,
            width: double.infinity,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
              return Container(
                height: 300,
                color: Colors.grey[200],
                child: Center(child: CircularProgressIndicator()),
              );
            },
          ),

          // ---- BOTÕES: curtir, comentar, compartilhar, salvar ----
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [

                // Curtir
                Icon(Icons.favorite_border, size: 28),
                SizedBox(width: 16),

                // Comentar
                Icon(Icons.chat_bubble_outline, size: 26),
                SizedBox(width: 16),

                // Compartilhar
                Icon(Icons.send_outlined, size: 26),

                Spacer(),

                // Salvar
                Icon(Icons.bookmark_border, size: 28),
              ],
            ),
          ),

          // ---- NÚMERO DE CURTIDAS ----
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              '$likes curtidas',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),

          SizedBox(height: 4),

          // ---- LEGENDA DO POST ----
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: RichText(
              text: TextSpan(
                style: TextStyle(color: Colors.black),
                children: [
                  // Nome em negrito
                  TextSpan(
                    text: '$username ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  // Legenda normal
                  TextSpan(text: caption),
                ],
              ),
            ),
          ),

          SizedBox(height: 12),
        ],
      ),
    );
  }
}