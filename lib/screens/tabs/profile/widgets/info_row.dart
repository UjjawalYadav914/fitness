import 'package:flutter/material.dart';
import 'package:my_fitness/screens/tabs/profile/widgets/info_card.dart';

/// ---------------- INFO ROW ----------------
class InfoRow extends StatelessWidget {
  final String title1, value1, title2, value2;

  const InfoRow(this.title1, this.value1, this.title2, this.value2, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InfoCard(title1, value1),
        const SizedBox(width: 10),
        InfoCard(title2, value2),
      ],
    );
  }
}
