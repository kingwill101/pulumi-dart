// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduledActionTargetActionResumeCluster({
  /// The identifier of the cluster to be resumed.
  required final pulumi.Input<String> clusterIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clusterIdentifier': clusterIdentifier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterIdentifier: pulumi.decodeInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
