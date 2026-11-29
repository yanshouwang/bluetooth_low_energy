import 'dart:typed_data';

import 'package:bluetooth_low_energy_darwin/bluetooth_low_energy_darwin.dart';
import 'package:bluetooth_low_energy_darwin/src/api.dart';
import 'package:bluetooth_low_energy_darwin/src/api.g.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('peripheral name is separate from the advertised local name', () {
    final peripheral = PeripheralArgs(
      uuidArgs: 'c72e1cd2-2be1-411f-8dc9-1bead4fbb8a3',
      nameArgs: 'Peripheral',
    ).toPeripheral();
    final advertisement = AdvertisementArgs(
      nameArgs: 'Local',
      serviceUUIDsArgs: [],
      serviceDataArgs: {},
    ).toAdvertisement();

    expect(peripheral, isA<DarwinPeripheral>());
    expect((peripheral as DarwinPeripheral).name, 'Peripheral');
    expect(advertisement.name, 'Local');
    expect(
      (PeripheralArgs(uuidArgs: peripheral.uuid.toString()).toPeripheral()
              as DarwinPeripheral)
          .name,
      isNull,
    );
  });
  test('raw manufacturer data retains a short field', () {
    final bytes = Uint8List.fromList([0x12]);
    final advertisement =
        AdvertisementArgs(
              serviceUUIDsArgs: [],
              serviceDataArgs: {},
              manufacturerSpecificDataArgs: bytes,
            ).toAdvertisement()
            as DarwinAdvertisement;

    expect(advertisement.rawManufacturerData, bytes);
    expect(advertisement.manufacturerSpecificData, isEmpty);
  });
}
