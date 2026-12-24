// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFlowSourceAddresses.
class const GetFlowSourceAddressesResult({
  /// A source IP address or CIDR range
  final List<String>? sourceAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourceAddresses': ?sourceAddresses};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceAddresses: pulumi.decodeOptional(
        map['sourceAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
