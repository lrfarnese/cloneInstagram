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
            username: 'usuario1',
            location: 'São Paulo, Brasil',
            imageColor: Colors.red,
            likes: 123,
            caption: 'Que dia incrível! ',
          ),
          _buildPost(
            username: 'usuario2',
            location: 'Rio de Janeiro',
            imageColor: Colors.green,
            likes: 456,
            caption: 'Natureza é tudo ',
          ),
          _buildPost(
            username: 'usuario3',
            location: 'Belo Horizonte',
            imageColor: Colors.blue,
            likes: 789,
            caption: 'Céu azul demais ',
          ),
          _buildPost(
            username: 'usuario4',
            location: 'Curitiba',
            imageColor: Colors.orange,
            likes: 321,
            caption: 'Pôr do sol incrível ',
          ),
          _buildPost(
            username: 'usuario5',
            location: 'Salvador',
            imageColor: Colors.blueGrey,
            likes: 654,
            caption: 'Saudade do mar ',
          ),
        ],
      ),
    );
  }


  Widget _buildPost({
    required String username,
    required String location,
    required Color imageColor,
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
                  child: Icon(Icons.person, color: Colors.white),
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
          Container(
            height: 300,
            color: imageColor,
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
