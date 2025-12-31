import 'package:flutter/material.dart';
import 'package:islami/tabs/quran/most_recently_item.dart';

class MostRecentlySection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 20, left: 20),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text('Most Recently', style: Theme.of(context).textTheme.titleMedium),
          SizedBox(height: 10),
          SizedBox(
            height: MediaQuery.sizeOf(context).height * 0.16,
            child: ListView.separated(
              scrollDirection: .horizontal,
              itemBuilder: (_, index) => MostRecentlyItem(),
              separatorBuilder: (_, _) => SizedBox(width: 10),
              itemCount: 10,
            ),
          ),
        ],
      ),
    );
  }
}
