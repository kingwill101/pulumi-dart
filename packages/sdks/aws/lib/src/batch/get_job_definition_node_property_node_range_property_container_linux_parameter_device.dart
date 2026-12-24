// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetJobDefinitionNodePropertyNodeRangePropertyContainerLinuxParameterDevice({
  /// Path on the container where the host volume is mounted.
  required final pulumi.Input<String> containerPath,

  /// Path for the device on the host container instance.
  required final pulumi.Input<String> hostPath,

  /// Explicit permissions to provide to the container for the device.
  required final pulumi.Input<List<String>> permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerPath': containerPath,
      'hostPath': hostPath,
      'permissions': permissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerPath: pulumi.decodeInput(
        map['containerPath'],
        pulumi.decodeString,
      ),
      hostPath: pulumi.decodeInput(map['hostPath'], pulumi.decodeString),
      permissions: pulumi.decodeInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
