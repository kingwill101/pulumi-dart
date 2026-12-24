// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Virtual disk model
class const VirtualDiskResponse({
  /// Gets or sets the controller id.
  final pulumi.Input<int?>? controllerKey,

  /// Gets or sets the device key value.
  final pulumi.Input<int?>? deviceKey,

  /// Gets or sets the device name.
  final pulumi.Input<String?>? deviceName,

  /// Gets or sets the disk mode.
  final pulumi.Input<String?>? diskMode,

  /// Gets or sets the disk object id.
  required final pulumi.Input<String> diskObjectId,

  /// Gets or sets the disk total size.
  final pulumi.Input<int?>? diskSizeGB,

  /// Gets or sets the disk backing type.
  final pulumi.Input<String?>? diskType,

  /// Gets or sets the label of the virtual disk in vCenter.
  required final pulumi.Input<String> label,

  /// Gets or sets the name of the virtual disk.
  final pulumi.Input<String?>? name,

  /// Gets or sets the unit number of the disk on the controller.
  final pulumi.Input<int?>? unitNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controllerKey': ?controllerKey,
      'deviceKey': ?deviceKey,
      'deviceName': ?deviceName,
      'diskMode': ?diskMode,
      'diskObjectId': diskObjectId,
      'diskSizeGB': ?diskSizeGB,
      'diskType': ?diskType,
      'label': label,
      'name': ?name,
      'unitNumber': ?unitNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controllerKey: pulumi.decodeOptionalInput(
        map['controllerKey'],
        pulumi.decodeInt,
      ),
      deviceKey: pulumi.decodeOptionalInput(map['deviceKey'], pulumi.decodeInt),
      deviceName: pulumi.decodeOptionalInput(
        map['deviceName'],
        pulumi.decodeString,
      ),
      diskMode: pulumi.decodeOptionalInput(
        map['diskMode'],
        pulumi.decodeString,
      ),
      diskObjectId: pulumi.decodeInput(
        map['diskObjectId'],
        pulumi.decodeString,
      ),
      diskSizeGB: pulumi.decodeOptionalInput(
        map['diskSizeGB'],
        pulumi.decodeInt,
      ),
      diskType: pulumi.decodeOptionalInput(
        map['diskType'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      unitNumber: pulumi.decodeOptionalInput(
        map['unitNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
