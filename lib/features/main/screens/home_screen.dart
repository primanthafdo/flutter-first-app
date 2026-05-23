import 'package:c_clark_workshop/core/constants/app_sizes.dart';
import 'package:c_clark_workshop/core/constants/app_spacing.dart';
import 'package:c_clark_workshop/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(
          left: AppSpacing.md,
          right: AppSpacing.md,
          top: 16,
          bottom: AppSpacing.xl,
        ),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage(
                    'assets/images/png/avatar_placeholder.png',
                  ),
                ),
                SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Good Morning!', style: context.textTheme.bodySmall),
                      Text(
                        'Primantha Fernando',
                        style: context.textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
                IconButton(onPressed: null, icon: Icon(Icons.notifications)),
              ],
            ),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIconConstraints: BoxConstraints.tightFor(
                  width: AppSizes.inputHeight,
                  height: AppSizes.inputHeight,
                ),
                prefixIcon: Center(
                  child: SvgPicture.asset(
                    'assets/icons/search.svg',
                    width: AppSizes.iconSm,
                    height: AppSizes.iconSm,
                  ),
                ),
                suffixIconConstraints: BoxConstraints.tightFor(
                  width: AppSizes.inputHeight,
                  height: AppSizes.inputHeight,
                ),
                suffixIcon: Center(
                  child: SvgPicture.asset(
                    'assets/icons/filter.svg',
                    width: AppSizes.iconSm,
                    height: AppSizes.iconSm,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
