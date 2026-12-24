// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskTarget({
  /// Sets the bus type for the disk device target, determining how it connects to the guest.
  final pulumi.Input<String?>? bus,

  /// Specifies the target device name for the disk device within the guest.
  final pulumi.Input<String?>? dev,
  final pulumi.Input<String?>? dpofua,

  /// Indicates whether the disk device is removable within the guest.
  final pulumi.Input<String?>? removable,

  /// Sets the rotational speed for the disk device, affecting its performance characteristics.
  final pulumi.Input<double?>? rotationRate,

  /// Configures the tray setting for the disk device, indicating whether the tray is open or closed.
  final pulumi.Input<String?>? tray,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bus': ?bus,
      'dev': ?dev,
      'dpofua': ?dpofua,
      'removable': ?removable,
      'rotationRate': ?rotationRate,
      'tray': ?tray,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bus: pulumi.decodeOptionalInput(map['bus'], pulumi.decodeString),
      dev: pulumi.decodeOptionalInput(map['dev'], pulumi.decodeString),
      dpofua: pulumi.decodeOptionalInput(map['dpofua'], pulumi.decodeString),
      removable: pulumi.decodeOptionalInput(
        map['removable'],
        pulumi.decodeString,
      ),
      rotationRate: pulumi.decodeOptionalInput(
        map['rotationRate'],
        pulumi.decodeNumber,
      ),
      tray: pulumi.decodeOptionalInput(map['tray'], pulumi.decodeString),
    );
  }
}
