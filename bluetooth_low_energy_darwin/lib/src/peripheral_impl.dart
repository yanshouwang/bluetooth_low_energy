import 'bluetooth_low_energy_peer_impl.dart';
import 'darwin_peripheral.dart';

final class PeripheralImpl extends BluetoothLowEnergyPeerImpl
    implements DarwinPeripheral {
  @override
  final String? name;

  PeripheralImpl({required super.uuid, this.name});

  @override
  int get hashCode => uuid.hashCode;

  @override
  bool operator ==(Object other) {
    return other is PeripheralImpl && other.uuid == uuid;
  }
}
