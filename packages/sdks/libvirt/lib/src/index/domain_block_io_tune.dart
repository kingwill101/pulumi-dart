// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_block_io_tune_device.dart';

class const DomainBlockIoTune({
  /// Defines specific device settings for block I/O tuning, enabling per-device performance modifications.
  final pulumi.Input<List<DomainBlockIoTuneDevice>?>? devices,

  /// Configures the overall weight for the block I/O tuning, affecting the global I/O scheduling policy.
  final pulumi.Input<double?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devices':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainBlockIoTuneDevice>,
            List<Map<String, dynamic>>
          >(
            devices,
            (value) =>
                pulumi.Input.encodeList<
                  DomainBlockIoTuneDevice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devices: pulumi.decodeOptionalInput(
        map['devices'],
        (value) =>
            pulumi.decodeObjectList(value, DomainBlockIoTuneDevice.fromMap),
      ),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeNumber),
    );
  }
}
