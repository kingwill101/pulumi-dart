// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Statistics information about resource consumption.
class const GoogleCloudAiplatformV1beta1ResourcesConsumedResponse({
  /// The number of replica hours used. Note that many replicas may run in parallel, and additionally any given work may be queued for some time. Therefore this value is not strictly related to wall time.
  required final pulumi.Input<double> replicaHours,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'replicaHours': replicaHours};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicaHours: pulumi.decodeInput(
        map['replicaHours'],
        pulumi.decodeNumber,
      ),
    );
  }
}
