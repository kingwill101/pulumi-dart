// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetKubernetesClusterMaintenancePolicy({
  /// The day for the service window of the Kubernetes cluster.
  required final pulumi.Input<String> day,

  /// The duration of the operation.
  required final pulumi.Input<String> duration,

  /// The start time of the upgrade operation.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day': day,
      'duration': duration,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeInput(map['day'], pulumi.decodeString),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
