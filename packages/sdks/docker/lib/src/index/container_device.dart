// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerDevice({
  /// The path in the container where the device will be bound. If not set, it defaults to the value of `hostPath`.
  final pulumi.Input<String?>? containerPath,

  /// The path on the host where the device is located.
  required final pulumi.Input<String> hostPath,

  /// The cgroup permissions given to the container to access the device. Defaults to `rwm`.
  final pulumi.Input<String?>? permissions,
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
        pulumi.decodeString,
      ),
    );
  }
}
