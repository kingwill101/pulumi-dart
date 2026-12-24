// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// volumeDevice describes a mapping of a raw block device within a container.
class const VolumeDevice({
  /// devicePath is the path inside of the container that the device will be mapped to.
  required final pulumi.Input<String> devicePath,

  /// name must match the name of a persistentVolumeClaim in the pod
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
