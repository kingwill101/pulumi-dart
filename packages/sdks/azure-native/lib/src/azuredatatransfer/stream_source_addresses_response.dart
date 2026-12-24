// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The source IP address and CIDR ranges of the stream
class const StreamSourceAddressesResponse({
  /// A source IP address or CIDR range
  final pulumi.Input<List<String>?>? sourceAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourceAddresses': ?sourceAddresses};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceAddresses: pulumi.decodeOptionalInput(
        map['sourceAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
