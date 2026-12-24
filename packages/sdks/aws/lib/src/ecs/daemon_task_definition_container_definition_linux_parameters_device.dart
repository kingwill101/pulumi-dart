// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DaemonTaskDefinitionContainerDefinitionLinuxParametersDevice({
  /// Path inside the container at which to expose the host device.
  final pulumi.Input<String?>? containerPath,

  /// Path for the device on the host container instance.
  required final pulumi.Input<String> hostPath,

  /// Explicit permissions to provide to the container for the device. Valid values: `read`, `write`, `mknod`.
  final pulumi.Input<List<String>?>? permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerPath': ?containerPath,
      'hostPath': hostPath,
      'permissions': ?permissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerPath: pulumi.decodeOptionalInput(
        map['containerPath'],
        pulumi.decodeString,
      ),
      hostPath: pulumi.decodeInput(map['hostPath'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
