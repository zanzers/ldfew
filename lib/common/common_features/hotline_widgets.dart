import 'package:amcen_app/utils/constant/text_string.dart';
import 'package:flutter/material.dart';

class HotLine_Container extends StatelessWidget {
  const HotLine_Container({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.red.withOpacity(0.02)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _HotlineItem(title: ATexts.pdrrMo, number: ATexts.pdrrMo_Num),
          _HotlineItem(
            title: ATexts.policeStation,
            number: ATexts.policeStation_Num,
          ),
          _HotlineItem(
            title: ATexts.phlippineCostGuard,
            number: ATexts.phlippineCostGuard_Num,
          ),
          _HotlineItem(title: ATexts.wescom, number: ATexts.wescom_Num),
        ],
      ),
    );
  }
}

class _HotlineItem extends StatelessWidget {
  const _HotlineItem({required this.title, required this.number});

  final String title;
  final String number;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(title, style: Theme.of(context).textTheme.bodyMedium),
          ),
          Text(
            number,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
