import 'package:bluetooth_low_energy_platform_interface/bluetooth_low_energy_platform_interface.dart';

import 'src/central_manager_impl.dart';
import 'src/peripheral_manager_impl.dart';

export 'src/darwin_advertisement.dart';
export 'src/darwin_central_manager.dart';
export 'src/darwin_peripheral.dart';

abstract class BluetoothLowEnergyDarwinPlugin {
  static void registerWith() {
    CentralManagerChannel.instance = CentralManagerChannelImpl();
    PeripheralManagerChannel.instance = PeripheralManagerChannelImpl();
  }
}
