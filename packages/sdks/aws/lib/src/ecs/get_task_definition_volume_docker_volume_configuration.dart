// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTaskDefinitionVolumeDockerVolumeConfiguration({
  /// Whether the Docker volume is created if it does not already exist.
  required final pulumi.Input<bool> autoprovision,

  /// Docker volume driver used.
  required final pulumi.Input<String> driver,

  /// Map of Docker driver-specific options.
  required final pulumi.Input<Map<String, String>> driverOpts,

  /// Map of custom metadata added to the Docker volume.
  required final pulumi.Input<Map<String, String>> labels,

  /// Scope for the Docker volume, either `task` or `shared`.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoprovision': autoprovision,
      'driver': driver,
      'driverOpts': driverOpts,
      'labels': labels,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoprovision: pulumi.decodeInput(
        map['autoprovision'],
        pulumi.decodeBool,
      ),
      driver: pulumi.decodeInput(map['driver'], pulumi.decodeString),
      driverOpts: pulumi.decodeInput(
        map['driverOpts'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
