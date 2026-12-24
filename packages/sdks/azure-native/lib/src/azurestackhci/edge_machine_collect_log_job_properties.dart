// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties for pausing a server in the cluster.
class const EdgeMachineCollectLogJobProperties({
  /// Deployment mode to trigger job.
  final pulumi.Input<dynamic>? deploymentMode,

  /// From date for log collection.
  required final pulumi.Input<String> fromDate,

  /// Job Type supported.
  /// Expected value is 'CollectLog'.
  required final pulumi.Input<String> jobType,

  /// To date for log collection.
  required final pulumi.Input<String> toDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentMode': ?deploymentMode,
      'fromDate': fromDate,
      'jobType': jobType,
      'toDate': toDate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentMode: pulumi.decodeOptionalInput(
        map['deploymentMode'],
        (value) => value,
      ),
      fromDate: pulumi.decodeInput(map['fromDate'], pulumi.decodeString),
      jobType: pulumi.decodeInput(map['jobType'], pulumi.decodeString),
      toDate: pulumi.decodeInput(map['toDate'], pulumi.decodeString),
    );
  }
}
