// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getClusters.
class const GetClustersResult({
  /// List of ECS cluster ARNs associated with the account.
  final List<String>? clusterArns,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clusterArns': ?clusterArns, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterArns: pulumi.decodeOptional(
        map['clusterArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
