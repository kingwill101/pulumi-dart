// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessInfrastructureTargetsResultIpIpv4({
  /// IP address of the target
  required final pulumi.Input<String> ipAddr,

  /// (optional) Private virtual network identifier for the target. If omitted, the default virtual network ID will be used.
  required final pulumi.Input<String> virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddr': ipAddr,
      'virtualNetworkId': virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddr: pulumi.decodeInput(map['ipAddr'], pulumi.decodeString),
      virtualNetworkId: pulumi.decodeInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
