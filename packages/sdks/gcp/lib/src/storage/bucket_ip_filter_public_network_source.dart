// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketIpFilterPublicNetworkSource({
  /// The list of public IPv4 and IPv6 CIDR ranges that can access the bucket and its data.
  required final pulumi.Input<List<String>> allowedIpCidrRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedIpCidrRanges': allowedIpCidrRanges};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedIpCidrRanges: pulumi.decodeInput(
        map['allowedIpCidrRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
