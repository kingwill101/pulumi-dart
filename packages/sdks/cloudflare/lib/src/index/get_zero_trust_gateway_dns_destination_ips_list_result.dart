// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewayDnsDestinationIpsListResult({
  required final pulumi.Input<String> backupIp,
  required final pulumi.Input<String> id,

  /// Specify whether the pair shared across multiple accounts (shared) or available exclusively to this account. Non-shared pairs can contain Cloudflare-owned IPs (dedicated) or customer-provided IPs (byoip).
  /// Available values: "shared", "dedicated", "byoip".
  required final pulumi.Input<String> pairType,
  required final pulumi.Input<String> primaryIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupIp': backupIp,
      'id': id,
      'pairType': pairType,
      'primaryIp': primaryIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupIp: pulumi.decodeInput(map['backupIp'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      pairType: pulumi.decodeInput(map['pairType'], pulumi.decodeString),
      primaryIp: pulumi.decodeInput(map['primaryIp'], pulumi.decodeString),
    );
  }
}
