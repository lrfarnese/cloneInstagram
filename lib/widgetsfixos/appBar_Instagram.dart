
import 'package:flutter/material.dart';

class AppbarInstagram extends StatefulWidget implements PreferredSizeWidget {

  const AppbarInstagram({super.key});

  @override
  State<StatefulWidget> createState() => _AppBarInstagramState();

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

class _AppBarInstagramState extends State<AppbarInstagram>{

  @override
  Widget build(BuildContext context) {

    return AppBar(
      backgroundColor: Colors.white,
      leading: IconButton(
          onPressed: (){},
          icon: Icon(Icons.add)
      ),

      title: Image.asset(
          'assets/imgd.png',
          height: 150,
          fit: BoxFit.contain,
      ),
      centerTitle: true,

      actions: [
        IconButton(
            onPressed: (){},
            icon: Icon(Icons.favorite_border))
      ],


    );
  }
}