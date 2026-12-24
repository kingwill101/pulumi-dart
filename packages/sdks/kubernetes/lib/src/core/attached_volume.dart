// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AttachedVolume describes a volume attached to a node
class const AttachedVolume({
  /// DevicePath represents the device path where the volume should be available
  required final pulumi.Input<String> devicePath,

  /// Name of the attached volume
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'devicePath': devicePath, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devicePath: pulumi.decodeInput(map['devicePath'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
