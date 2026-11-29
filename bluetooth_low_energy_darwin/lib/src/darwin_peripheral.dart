import 'package:bluetooth_low_energy_platform_interface/bluetooth_low_energy_platform_interface.dart';

/// A peripheral discovered by CoreBluetooth.
abstract interface class DarwinPeripheral implements Peripheral {
  /// The CoreBluetooth peripheral name, if known.
  ///
  /// This can differ from the local name in the current advertisement.
  String? get name;
}
