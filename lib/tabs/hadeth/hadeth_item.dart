import 'package:flutter/material.dart';
import 'package:islami/app_theme.dart';

class HadethItem extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.sizeOf(context).height;
    TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 12, left: 8, right: 8),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Image.asset(
                  'assets/images/hadeth_header_left.png',
                  height: screenHeight * 0.1,
                  fit: BoxFit.fill,
                ),
                Text(
                  'data',
                  style: textTheme.headlineSmall!.copyWith(
                    color: AppTheme.black,
                  ),
                ),
                Image.asset(
                  'assets/images/hadeth_header_right.png',
                  height: screenHeight * 0.1,
                  fit: BoxFit.fill,
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              height: double.infinity,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/hadeth_card_background.png'),
                ),
              ),
              child: ListView.separated(
                itemBuilder: (_, index) => Text(
                  'data',
                  style: textTheme.titleMedium!.copyWith(color: AppTheme.black),
                  textAlign: TextAlign.center,
                ),
                separatorBuilder: (_, _) => SizedBox(height: 4),
                itemCount: 50,
              ),
            ),
          ),
          Image.asset(
            'assets/images/hadeth_footer.png',
            width: double.infinity,
            fit: BoxFit.fill,
          ),
        ],
      ),
    );
  }
}
