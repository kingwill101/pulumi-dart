// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDnsLocationsResultNetwork({
  /// Specify the IPv4 address or IPv4 CIDR. Limit IPv4 CIDRs to a maximum of /24.
  required final pulumi.Input<String> network,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'network': network};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
    );
  }
}
