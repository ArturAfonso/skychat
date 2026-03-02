

import 'package:flutter/material.dart';
import 'package:flutter_mdi_icons/flutter_mdi_icons.dart';
import 'package:skychat/app/modules/home/widgets/main_area/suggetions_card_widget.dart';

class SuggestionGrid extends StatelessWidget {
  const SuggestionGrid({super.key});

  static const _suggestions = [
    (Mdi.consoleLine, 'Explique como funciona uma rede neural'),
    (Mdi.flashOutline, 'Crie um script Python para automação'),
    (Icons.shield_outlined, 'Quais são as leis da robótica de Asimov?'),
    (Mdi.robotAngryOutline, 'Quando é o Dia do Julgamento?'),
  ];

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 700),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 3.2,
        children: _suggestions
            .map((s) => SuggestionCard(icon: s.$1, text: s.$2))
            .toList(),
      ),
    );
  }
}