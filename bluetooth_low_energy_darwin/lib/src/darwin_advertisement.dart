import 'dart:typed_data';

import 'package:bluetooth_low_energy_platform_interface/bluetooth_low_energy_platform_interface.dart';

/// An advertisement received from CoreBluetooth.
final class DarwinAdvertisement implements Advertisement {
  @override
  final String? name;
  @override
  final List<UUID> serviceUUIDs;
  @override
  final Map<UUID, Uint8List> serviceData;
  @override
  final List<ManufacturerSpecificData> manufacturerSpecificData;

  /// The original manufacturer field, including its company identifier.
  final Uint8List? rawManufacturerData;

  DarwinAdvertisement({
    required this.name,
    required this.serviceUUIDs,
    required this.serviceData,
    required this.manufacturerSpecificData,
    required this.rawManufacturerData,
  });
}
