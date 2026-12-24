// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration information for the secondary cluster. This should be set if and only if the cluster is of type SECONDARY.
class const SecondaryConfigAlloydbV1alpha({
  /// The name of the primary cluster name with the format: * projects/{project}/locations/{region}/clusters/{cluster_id}
  final pulumi.Input<String?>? primaryClusterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'primaryClusterName': ?primaryClusterName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryClusterName: pulumi.decodeOptionalInput(
        map['primaryClusterName'],
        pulumi.decodeString,
      ),
    );
  }
}
