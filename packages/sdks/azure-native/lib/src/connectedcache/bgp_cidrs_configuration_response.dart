// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Mcc cache node Bgp Cidr details.
class const BgpCidrsConfigurationResponse({
  /// Mcc cache node Bgp Cidr details.
  required final pulumi.Input<List<String>> bgpCidrs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bgpCidrs': bgpCidrs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpCidrs: pulumi.decodeInput(
        map['bgpCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
