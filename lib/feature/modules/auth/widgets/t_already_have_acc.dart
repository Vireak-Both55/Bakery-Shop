import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:flutter/material.dart';

class TAlreadyHaveAcc extends StatelessWidget {
  const TAlreadyHaveAcc({
    super.key,
    required this.textSignIn,
    this.navTo,
    required this.textHaveAcc,
  });
  final String textSignIn;
  final VoidCallback? navTo;
  final String textHaveAcc;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(textHaveAcc, style: Theme.of(context).textTheme.bodySmall),
        SizedBox(width: TSpace.spaceItem),
        InkWell(
          onTap: navTo,
          child: Text(textSignIn, style: Theme.of(context).textTheme.bodySmall),
        ),
      ],
    );
  }
}
