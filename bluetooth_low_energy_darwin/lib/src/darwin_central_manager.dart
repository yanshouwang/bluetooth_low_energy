import 'package:bluetooth_low_energy_platform_interface/bluetooth_low_energy_platform_interface.dart';

/// A central manager backed by CoreBluetooth.
abstract interface class DarwinCentralManager implements CentralManager {
  /// Starts discovery, optionally coalescing repeated advertisements.
  ///
  /// When [allowDuplicates] is false, CoreBluetooth controls when a known
  /// peripheral is reported again.
  @override
  Future<void> startDiscovery({
    List<UUID>? serviceUUIDs,
    bool allowDuplicates = true,
  });
}
