// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterAvailableVersionResponse({
  /// The last date the version of the platform is supported.
  required final pulumi.Input<String> supportExpiryDate,

  /// The version of the cluster to be deployed.
  required final pulumi.Input<String> targetClusterVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'supportExpiryDate': supportExpiryDate,
      'targetClusterVersion': targetClusterVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      supportExpiryDate: pulumi.decodeInput(
        map['supportExpiryDate'],
        pulumi.decodeString,
      ),
      targetClusterVersion: pulumi.decodeInput(
        map['targetClusterVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
