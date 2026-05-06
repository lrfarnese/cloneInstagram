import 'package:flutter/material.dart';
import 'package:instagramclone/widgetsfixos/feed/avatar_list.dart';
import 'package:instagramclone/widgetsfixos/feed/posts_list.dart';

class InstagramScreen extends StatefulWidget{
  const InstagramScreen({super.key});

  @override
  State<StatefulWidget> createState() => _InstagramScreenState();

}
class _InstagramScreenState extends State<InstagramScreen>{

  @override
  Widget build(BuildContext context) {
     return Column(
       children: [
         AvatarList(),
         PostsList()
       ],
     );
  }

}