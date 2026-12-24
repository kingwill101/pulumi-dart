// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IP Group properties.
class const IpGroupProperties({
  /// IP Address type.
  final pulumi.Input<dynamic>? ipAddressType,

  /// List of IP Prefixes.
  final pulumi.Input<List<String>?>? ipPrefixes,

  /// IP Group name.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddressType': ?ipAddressType,
      'ipPrefixes': ?ipPrefixes,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        (value) => value,
      ),
      ipPrefixes: pulumi.decodeOptionalInput(
        map['ipPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
