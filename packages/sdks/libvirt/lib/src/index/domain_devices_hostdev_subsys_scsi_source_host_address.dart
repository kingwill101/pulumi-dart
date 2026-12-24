// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesHostdevSubsysScsiSourceHostAddress({
  /// Configures the bus number for the SCSI host address.
  final pulumi.Input<double?>? bus,

  /// Defines the SCSI controller number for the device's address.
  final pulumi.Input<double?>? controller,

  /// Specifies the target ID for the SCSI device's address.
  final pulumi.Input<double?>? target,

  /// Indicates the unit number in the SCSI address for the device.
  final pulumi.Input<double?>? unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bus': ?bus,
      'controller': ?controller,
      'target': ?target,
      'unit': ?unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bus: pulumi.decodeOptionalInput(map['bus'], pulumi.decodeNumber),
      controller: pulumi.decodeOptionalInput(
        map['controller'],
        pulumi.decodeNumber,
      ),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeNumber),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeNumber),
    );
  }
}
