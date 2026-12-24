// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccessLevelsAccessLevelBasicConditionVpcNetworkSourceVpcSubnetwork({
  /// Required. Network name to be allowed by this Access Level. Networks of foreign organizations requires `compute.network.get` permission to be granted to caller.
  required final pulumi.Input<String> network,

  /// CIDR block IP subnetwork specification. Must be IPv4.
  final pulumi.Input<List<String>?>? vpcIpSubnetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'network': network,
      'vpcIpSubnetworks': ?vpcIpSubnetworks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      vpcIpSubnetworks: pulumi.decodeOptionalInput(
        map['vpcIpSubnetworks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
