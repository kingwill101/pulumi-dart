// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualNetworkGatewayCustomRoute({
  /// A list of address blocks reserved for this virtual network in CIDR notation.
  required final pulumi.Input<List<String>> addressPrefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'addressPrefixes': addressPrefixes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
