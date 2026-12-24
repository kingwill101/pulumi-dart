// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AddressSpace contains an array of IP address ranges that can be used by subnets of the virtual network.
class const AddressSpaceResponse({
  /// A list of address blocks reserved for this virtual network in CIDR notation.
  final pulumi.Input<List<String>?>? addressPrefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'addressPrefixes': ?addressPrefixes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeOptionalInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
