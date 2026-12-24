// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobQueueComputeEnvironmentOrder({
  /// ARN of the compute environment.
  required final pulumi.Input<String> computeEnvironment,

  /// Order of the compute environment. Compute environments are tried in ascending order. For example, if two compute environments are associated with a job queue, the compute environment with a lower order integer value is tried for job placement first.
  required final pulumi.Input<int> order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeEnvironment': computeEnvironment,
      'order': order,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeEnvironment: pulumi.decodeInput(
        map['computeEnvironment'],
        pulumi.decodeString,
      ),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
    );
  }
}
