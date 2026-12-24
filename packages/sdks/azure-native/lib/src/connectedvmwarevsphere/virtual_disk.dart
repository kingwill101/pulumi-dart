// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Virtual disk model
class const VirtualDisk({
  /// Gets or sets the controller id.
  final pulumi.Input<int?>? controllerKey,

  /// Gets or sets the device key value.
  final pulumi.Input<int?>? deviceKey,

  /// Gets or sets the device name.
  final pulumi.Input<String?>? deviceName,

  /// Gets or sets the disk mode.
  final pulumi.Input<dynamic>? diskMode,

  /// Gets or sets the disk total size.
  final pulumi.Input<int?>? diskSizeGB,

  /// Gets or sets the disk backing type.
  final pulumi.Input<dynamic>? diskType,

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
      'diskSizeGB': ?diskSizeGB,
      'diskType': ?diskType,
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
      diskMode: pulumi.decodeOptionalInput(map['diskMode'], (value) => value),
      diskSizeGB: pulumi.decodeOptionalInput(
        map['diskSizeGB'],
        pulumi.decodeInt,
      ),
      diskType: pulumi.decodeOptionalInput(map['diskType'], (value) => value),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      unitNumber: pulumi.decodeOptionalInput(
        map['unitNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
