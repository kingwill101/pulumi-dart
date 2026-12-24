// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TaskDefinitionVolumeDockerVolumeConfiguration({
  /// If this value is `true`, the Docker volume is created if it does not already exist. *Note*: This field is only used if the scope is `shared`.
  final pulumi.Input<bool?>? autoprovision,

  /// Docker volume driver to use. The driver value must match the driver name provided by Docker because it is used for task placement.
  final pulumi.Input<String?>? driver,

  /// Map of Docker driver specific options.
  final pulumi.Input<Map<String, String>?>? driverOpts,

  /// Map of custom metadata to add to your Docker volume.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Scope for the Docker volume, which determines its lifecycle, either `task` or `shared`.  Docker volumes that are scoped to a `task` are automatically provisioned when the task starts and destroyed when the task stops. Docker volumes that are scoped as `shared` persist after the task stops.
  final pulumi.Input<String?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoprovision': ?autoprovision,
      'driver': ?driver,
      'driverOpts': ?driverOpts,
      'labels': ?labels,
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoprovision: pulumi.decodeOptionalInput(
        map['autoprovision'],
        pulumi.decodeBool,
      ),
      driver: pulumi.decodeOptionalInput(map['driver'], pulumi.decodeString),
      driverOpts: pulumi.decodeOptionalInput(
        map['driverOpts'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
    );
  }
}
