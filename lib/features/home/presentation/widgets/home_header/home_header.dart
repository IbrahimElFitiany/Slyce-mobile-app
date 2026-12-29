import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slyce/features/home/presentation/widgets/home_header/select_address_bottom_sheet.dart';
import 'package:slyce/features/home/presentation/widgets/home_header/typewriter_search_bar.dart';
import 'package:slyce/shared/auth/session_provider.dart';
import 'package:slyce/shared/app_colors.dart';

class HomeHeader extends ConsumerWidget {
  
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final sessionUser = ref.watch(sessionProvider);
    final String? profileUrl = sessionUser.isAuthenticated ? sessionUser.user?.profilePicture : null;
    final bool hasProfileImage = profileUrl != null && profileUrl.isNotEmpty;

    const String locationName = "El Shorouk - 9th Area";

    void onLocationTap() {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: AppColors.cream,
        isDismissible: true,
        builder: (context) => const SelectAddressBottomSheet(),
      );
    }

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.green,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12,5,12,16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // pfp , location selection and notification
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  
                  CircleAvatar(
                    radius: 22,
                    backgroundImage: !hasProfileImage
                      ? const AssetImage("assets/images/default_profile_picture.jpg")
                      : null,
                    child: hasProfileImage
                      ? ClipOval(
                          child: CachedNetworkImage(
                            imageUrl: profileUrl,
                            width: 44,
                            height: 44,
                            fit: BoxFit.cover,
                            progressIndicatorBuilder: (context, url, progress) => const Center(
                              child: SizedBox(
                                width: 44,
                                height: 44,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.cream,
                                ),
                              ),
                            ),
                            errorWidget: (context, url, error) => Image.asset(
                              "assets/images/default_profile_picture.jpg",
                              width: 44,
                              height: 44,
                              fit: BoxFit.cover,
                            ),
                          ),
                        )
                      : null,
                  ),

                  GestureDetector(
                    onTap: onLocationTap,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                    
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Delivery Location",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.cream.withValues(alpha: 0.8),
                              ),
                            ),
                            Icon(
                              Icons.arrow_drop_down,
                              color: AppColors.cream,
                              size: 18,
                            )
                          ],
                        ),
                    
                        Text(
                          locationName,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: AppColors.cream,
                          ),
                        )
                    
                      ],
                    ),
                  ),
                  
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: AppColors.cream,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints.tightFor(width: 44, height: 44),
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_none_rounded, size: 24),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 6), 

              // Name
              Text(
                '${_timedGreeting()} ${sessionUser.isAuthenticated ? sessionUser.user!.name : 'Guest' }',
                style: const TextStyle(
                  fontSize: 27,
                  letterSpacing: -0.1,
                  fontWeight: FontWeight.w800,
                  color: AppColors.cream,
                ),
              ),

              SizedBox(height: 8), 
    
              // Search bar
              const TypewriterSearchBar()
            ],
          ),
        ),
      ),
    );
  }
}

String _timedGreeting() {
  final localTime = DateTime.now().toLocal();

  return switch (localTime.hour) {
    >= 5 && < 12 => 'Morning,',
    >= 12 && < 17 => 'Afternoon,',
    >= 17 && < 22 => 'Evening,',
    _ => 'Hey,',
  };
}


