class AddressLocation {

  final String city;
  final String area;
  final double latitude;
  final double longitude;

  const new({
    required this.city,
    required this.area,
    required this.latitude,
    required this.longitude,
  });

  factory AddressLocation.fromJson(Map<String, dynamic> json) {

    return AddressLocation(
      city: json['city'] as String,
      area: json['area'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }

}

class Address {

  final String addressLabel;
  final AddressLocation addressLocation;
  final bool isPrimary;

  const new({
    required this.addressLabel,
    required this.addressLocation,
    required this.isPrimary,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      addressLabel: json['addressLabel'] as String,
      addressLocation: AddressLocation.fromJson(
        json['addressLocation'] as Map<String, dynamic>,
      ),
      isPrimary: json['isPrimary'] as bool? ?? false,
    );
  }
}