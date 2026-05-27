import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:luxe_auto_app/core/constants/app_strings.dart';
import 'package:iconsax/iconsax.dart';
import 'package:luxe_auto_app/presentation/widgets/common_widgets.dart';

class SearchScreen extends ConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Basic placeholder for search
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.search),
      ),
      body: const EmptyStateWidget(
        icon: Iconsax.search_normal,
        title: 'Search Cars',
        description: 'Find your perfect car. Search functionality coming soon.',
      ),
    );
  }
}
