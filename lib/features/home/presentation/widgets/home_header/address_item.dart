import 'package:flutter/material.dart';
import 'package:slyce/shared/app_colors.dart';

class AddressItem extends StatelessWidget {
  
  final String addressLabel;
  final String addressLocation;
  final bool isSelected;
  final VoidCallback? onTap;

  const AddressItem({
    super.key,
    required this.addressLabel,
    required this.addressLocation,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected ? AppColors.green : AppColors.outlineGrey,
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        leading: const CircleAvatar(
          backgroundColor: Color.fromARGB(255, 214, 213, 213),
          child: Icon(Icons.location_on_outlined),
        ),
        title: Text(
          addressLabel,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(addressLocation),
        trailing: isSelected
            ? const Icon(Icons.check_circle, color: AppColors.green)
            : null,
        onTap: onTap,
      ),
    );
  }
}