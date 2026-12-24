// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for WorkerPool autoscaling.
class const AutoscalingSettingsResponse({
  /// The algorithm to use for autoscaling.
  required final pulumi.Input<String> algorithm,

  /// The maximum number of workers to cap scaling at.
  required final pulumi.Input<int> maxNumWorkers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': algorithm,
      'maxNumWorkers': maxNumWorkers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], pulumi.decodeString),
      maxNumWorkers: pulumi.decodeInput(map['maxNumWorkers'], pulumi.decodeInt),
    );
  }
}
