import 'package:bluetooth_low_energy_darwin/bluetooth_low_energy_darwin.dart';
import 'package:bluetooth_low_energy_darwin/src/api.g.dart';
import 'package:bluetooth_low_energy_darwin/src/central_manager_impl.dart';
import 'package:bluetooth_low_energy_platform_interface/bluetooth_low_energy_platform_interface.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'Darwin scan defaults to duplicates and allows callers to opt out',
    () async {
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      const channelPrefix =
          'dev.flutter.pigeon.bluetooth_low_energy_darwin.CentralManagerHostApi';
      const codec = CentralManagerHostApi.pigeonChannelCodec;
      const initialize = BasicMessageChannel<Object?>(
        '$channelPrefix.initialize',
        codec,
      );
      const getState = BasicMessageChannel<Object?>(
        '$channelPrefix.getState',
        codec,
      );
      const startDiscovery = BasicMessageChannel<Object?>(
        '$channelPrefix.startDiscovery',
        codec,
      );
      final requests = <Object?>[];
      messenger.setMockDecodedMessageHandler(initialize, (_) async => [null]);
      messenger.setMockDecodedMessageHandler(
        getState,
        (_) async => [BluetoothLowEnergyStateArgs.poweredOn],
      );
      messenger.setMockDecodedMessageHandler(startDiscovery, (message) async {
        requests.add(message);
        return [null];
      });
      addTearDown(() {
        for (final channel in [initialize, getState, startDiscovery]) {
          messenger.setMockDecodedMessageHandler(channel, null);
        }
      });

      final DarwinCentralManager manager = CentralManagerImpl();
      final uuid = UUID.fromString('180a');
      await manager.startDiscovery();
      await manager.startDiscovery(
        serviceUUIDs: [uuid],
        allowDuplicates: false,
      );
      await Future<void>.delayed(Duration.zero);

      expect(requests, [
        [<String>[], true],
        [
          [uuid.toString()],
          false,
        ],
      ]);
    },
  );
}
