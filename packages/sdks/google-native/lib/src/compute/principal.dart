// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [Deprecated] All fields defined in a principal are ANDed.
class const Principal({
  /// An expression to specify custom condition.
  final pulumi.Input<String?>? condition,

  /// The groups the principal belongs to. Exact match, prefix match, and suffix match are supported.
  final pulumi.Input<List<String>?>? groups,

  /// IPv4 or IPv6 address or range (In CIDR format)
  final pulumi.Input<List<String>?>? ips,

  /// The namespaces. Exact match, prefix match, and suffix match are supported.
  final pulumi.Input<List<String>?>? namespaces,

  /// Negate of groups. Specifies exclusions.
  final pulumi.Input<List<String>?>? notGroups,

  /// Negate of IPs. Specifies exclusions.
  final pulumi.Input<List<String>?>? notIps,

  /// Negate of namespaces. Specifies exclusions.
  final pulumi.Input<List<String>?>? notNamespaces,

  /// Negate of users. Specifies exclusions.
  final pulumi.Input<List<String>?>? notUsers,

  /// A map of Istio attribute to expected values. Exact match, prefix match, and suffix match are supported for values. For example, `request.headers[version]: "v1"`. The properties are ANDed together.
  final pulumi.Input<Map<String, String>?>? properties,

  /// The user names/IDs or service accounts. Exact match, prefix match, and suffix match are supported.
  final pulumi.Input<List<String>?>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': ?condition,
      'groups': ?groups,
      'ips': ?ips,
      'namespaces': ?namespaces,
      'notGroups': ?notGroups,
      'notIps': ?notIps,
      'notNamespaces': ?notNamespaces,
      'notUsers': ?notUsers,
      'properties': ?properties,
      'users': ?users,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      groups: pulumi.decodeOptionalInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ips: pulumi.decodeOptionalInput(
        map['ips'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      namespaces: pulumi.decodeOptionalInput(
        map['namespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notGroups: pulumi.decodeOptionalInput(
        map['notGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notIps: pulumi.decodeOptionalInput(
        map['notIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notNamespaces: pulumi.decodeOptionalInput(
        map['notNamespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notUsers: pulumi.decodeOptionalInput(
        map['notUsers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      users: pulumi.decodeOptionalInput(
        map['users'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
