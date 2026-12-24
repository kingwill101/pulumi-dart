// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDnsLocationsResultEndpointsDohNetwork({
  /// Specify the IP address or IP CIDR.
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
