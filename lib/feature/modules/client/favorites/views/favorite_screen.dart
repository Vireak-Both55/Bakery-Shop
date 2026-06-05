import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/modules/client/favorites/widgets/t_favorite_food.dart';
import 'package:bakery_shop/feature/modules/client/favorites/widgets/t_favorite_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Favorite Food")),
      body: Padding(
        padding: const EdgeInsets.all(TSpace.spacePadding),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Your Favorite Food",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: TSpace.spaceBetweenSection),
              TFavoriteForm(),
              SizedBox(height: TSpace.spaceBetweenSection),
              TFavoriteFood(),
            ],
          ),
        ),
      ),
    );
  }
}
