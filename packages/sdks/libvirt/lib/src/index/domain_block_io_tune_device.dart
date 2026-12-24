// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainBlockIoTuneDevice({
  /// Specifies the path of the block device to which the tuning parameters apply.
  required final pulumi.Input<String> path,

  /// Sets the maximum number of bytes per second that can be read from the device.
  final pulumi.Input<double?>? readBytesSec,

  /// Sets the maximum number of read I/O operations per second that can be performed on the device.
  final pulumi.Input<double?>? readIopsSec,

  /// Configures the relative weight of the device, influencing scheduling priority during I/O operations.
  final pulumi.Input<double?>? weight,

  /// Sets the maximum number of bytes per second that can be written to the device.
  final pulumi.Input<double?>? writeBytesSec,

  /// Sets the maximum number of write I/O operations per second that can be performed on the device.
  final pulumi.Input<double?>? writeIopsSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path': path,
      'readBytesSec': ?readBytesSec,
      'readIopsSec': ?readIopsSec,
      'weight': ?weight,
      'writeBytesSec': ?writeBytesSec,
      'writeIopsSec': ?writeIopsSec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      readBytesSec: pulumi.decodeOptionalInput(
        map['readBytesSec'],
        pulumi.decodeNumber,
      ),
      readIopsSec: pulumi.decodeOptionalInput(
        map['readIopsSec'],
        pulumi.decodeNumber,
      ),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeNumber),
      writeBytesSec: pulumi.decodeOptionalInput(
        map['writeBytesSec'],
        pulumi.decodeNumber,
      ),
      writeIopsSec: pulumi.decodeOptionalInput(
        map['writeIopsSec'],
        pulumi.decodeNumber,
      ),
    );
  }
}
