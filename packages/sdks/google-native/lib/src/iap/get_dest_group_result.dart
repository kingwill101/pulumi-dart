// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDestGroup.
class const GetDestGroupResult({
  /// Unordered list. List of CIDRs that this group applies to.
  final List<String>? cidrs,

  /// Unordered list. List of FQDNs that this group applies to.
  final List<String>? fqdns,

  /// Immutable. Identifier for the TunnelDestGroup. Must be unique within the project and contain only lower case letters (a-z) and dashes (-).
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cidrs': ?cidrs, 'fqdns': ?fqdns, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrs: pulumi.decodeOptional(
        map['cidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fqdns: pulumi.decodeOptional(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
