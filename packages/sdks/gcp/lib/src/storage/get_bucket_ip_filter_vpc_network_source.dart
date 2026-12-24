// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketIpFilterVpcNetworkSource({
  /// The list of public or private IPv4 and IPv6 CIDR ranges that can access the bucket.
  required final pulumi.Input<List<String>> allowedIpCidrRanges,

  /// Name of the network. Format: projects/{PROJECT_ID}/global/networks/{NETWORK_NAME}
  required final pulumi.Input<String> network,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedIpCidrRanges': allowedIpCidrRanges,
      'network': network,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedIpCidrRanges: pulumi.decodeInput(
        map['allowedIpCidrRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
    );
  }
}
