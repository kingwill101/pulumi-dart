// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This data object type contains the properties of a SCSI controller device attached to a virtual machine that is reported by the controller.
class const VirtualSCSIControllerResponse({
  /// Gets or sets the bus number of the controller.
  final pulumi.Input<int?>? busNumber,

  /// Gets or sets the key of the controller.
  final pulumi.Input<int?>? controllerKey,

  /// Gets or sets the SCSI controller unit number.
  final pulumi.Input<int?>? scsiCtlrUnitNumber,

  /// Gets or sets the sharing mode.
  final pulumi.Input<String?>? sharing,

  /// Gets or sets the controller type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'busNumber': ?busNumber,
      'controllerKey': ?controllerKey,
      'scsiCtlrUnitNumber': ?scsiCtlrUnitNumber,
      'sharing': ?sharing,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      busNumber: pulumi.decodeOptionalInput(map['busNumber'], pulumi.decodeInt),
      controllerKey: pulumi.decodeOptionalInput(
        map['controllerKey'],
        pulumi.decodeInt,
      ),
      scsiCtlrUnitNumber: pulumi.decodeOptionalInput(
        map['scsiCtlrUnitNumber'],
        pulumi.decodeInt,
      ),
      sharing: pulumi.decodeOptionalInput(map['sharing'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
