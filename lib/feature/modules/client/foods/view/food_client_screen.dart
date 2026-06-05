import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/modules/client/foods/widgets/t_food_client.dart';
import 'package:bakery_shop/feature/modules/client/foods/widgets/t_food_client_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class FoodClientScreen extends StatelessWidget {
  const FoodClientScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(TText.clientFood)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSpace.spacePadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Oder food now",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: TSpace.spaceBetweenSection),
              TFoodClientForm(),
              SizedBox(height: TSpace.spaceBetweenSection),
              TFoodClient(),
            ],
          ),
        ),
      ),
    );
  }
}
