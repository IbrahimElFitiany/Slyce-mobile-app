import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';
import 'package:slyce/features/home/data/repositories/home_screen_repository.dart';
import 'package:slyce/features/home/presentation/widgets/home_header/address_item.dart';
import 'package:slyce/shared/app_colors.dart';
import 'package:slyce/shared/error_messages.dart';
import 'package:slyce/shared/widgets/async_error_view.dart';

class SelectAddressBottomSheet extends ConsumerWidget {

  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
  
    final addressesAsync = ref.watch(addressesProvider);

    return DraggableScrollableSheet(
      initialChildSize: 0.8,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // drag handle + title
            Container(
              decoration: const BoxDecoration(
                color: AppColors.cream,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  //handle
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.outlineGrey,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  
                  //title
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 11, vertical: 16),
                    child: Text(
                      'Choose delivery location',
                      style: TextStyle(
                        fontSize: 22,
                        letterSpacing: -0.2,
                        color: AppColors.charcoal,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // address list
            Expanded(
              child: addressesAsync.when(
                skipLoadingOnRefresh: false,
                loading: () => _AddressShimmerList( scrollController: scrollController),
                error: (error, stackTrace) {
                  return Align(
                    alignment: Alignment.topCenter,
                    child: AsyncErrorView(
                      message: networkErrorMessage(error),
                      onRetry: () => ref.invalidate(addressesProvider),
                    ),
                  );
                },
                data: (addresses) {

                  if (addresses.isEmpty) {
                    return const Center(
                      child: Text('No saved addresses yet'),
                    );
                  }

                  return ListView.separated(
                    controller: scrollController,
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                    itemCount: addresses.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final address = addresses[index];

                      return AddressItem(
                        addressLabel: address.addressLabel,
                        addressLocation:
                            '${address.addressLocation.city} - ${address.addressLocation.area}',
                        isSelected: address.isPrimary,
                        onTap: () {
                          debugPrint('Selected: ${address.addressLabel}');
                        },
                      );
                    },
                  );
                },
              ),
            ),

            // Bottom bar: upward shadow + edge-to-edge divider + action button
            Container(
              decoration: const BoxDecoration(
                color: AppColors.cream,
                boxShadow: [
                  BoxShadow(
                    color: Color.fromARGB(101, 161, 161, 161),
                    blurRadius: 10,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Divider(color: AppColors.outlineGrey, height: 1, thickness: 1),
                  SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                      child: OutlinedButton(
                        onPressed: () {
                          debugPrint('Add new address button');
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.charcoal,
                          side: const BorderSide(color: AppColors.outlineGrey),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(22),
                          ),
                        ),
                        child: Row(
                          children: const [
                            Icon(Icons.location_pin, size: 20),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Add new address',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Icon(Icons.arrow_forward_ios_rounded, size: 18),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _AddressShimmerList extends StatelessWidget {

  const new ({required this.scrollController});

  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {

    return Shimmer.fromColors(
      baseColor: AppColors.outlineGrey.withValues(alpha: 0.35),
      highlightColor: AppColors.cream,
      child: ListView.separated(
        controller: scrollController,
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        itemCount: 4,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (_, _) => Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.outlineGrey),
            borderRadius: BorderRadius.circular(15),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            leading: const CircleAvatar(
              backgroundColor: Colors.white,
            ),
            title: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                width: 90,
                height: 14,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
            subtitle: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                margin: const EdgeInsets.only(top: 6),
                width: 170,
                height: 12,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}