// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterGcpConfigAccessConfigPublicClusterConfig({
  /// A list of IPv4 addresses or CIDR ranges that are allowed to connect to the cluster. To protect your cluster, allow access from only trusted external IP ranges. Don't expose your cluster to untrusted ranges.
  required final pulumi.Input<List<String>> allowedSourceIpRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedSourceIpRanges': allowedSourceIpRanges};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedSourceIpRanges: pulumi.decodeInput(
        map['allowedSourceIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
