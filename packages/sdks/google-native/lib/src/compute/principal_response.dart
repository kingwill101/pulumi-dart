// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [Deprecated] All fields defined in a principal are ANDed.
class const PrincipalResponse({
  /// An expression to specify custom condition.
  required final pulumi.Input<String> condition,

  /// The groups the principal belongs to. Exact match, prefix match, and suffix match are supported.
  required final pulumi.Input<List<String>> groups,

  /// IPv4 or IPv6 address or range (In CIDR format)
  required final pulumi.Input<List<String>> ips,

  /// The namespaces. Exact match, prefix match, and suffix match are supported.
  required final pulumi.Input<List<String>> namespaces,

  /// Negate of groups. Specifies exclusions.
  required final pulumi.Input<List<String>> notGroups,

  /// Negate of IPs. Specifies exclusions.
  required final pulumi.Input<List<String>> notIps,

  /// Negate of namespaces. Specifies exclusions.
  required final pulumi.Input<List<String>> notNamespaces,

  /// Negate of users. Specifies exclusions.
  required final pulumi.Input<List<String>> notUsers,

  /// A map of Istio attribute to expected values. Exact match, prefix match, and suffix match are supported for values. For example, `request.headers[version]: "v1"`. The properties are ANDed together.
  required final pulumi.Input<Map<String, String>> properties,

  /// The user names/IDs or service accounts. Exact match, prefix match, and suffix match are supported.
  required final pulumi.Input<List<String>> users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': condition,
      'groups': groups,
      'ips': ips,
      'namespaces': namespaces,
      'notGroups': notGroups,
      'notIps': notIps,
      'notNamespaces': notNamespaces,
      'notUsers': notUsers,
      'properties': properties,
      'users': users,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeInput(map['condition'], pulumi.decodeString),
      groups: pulumi.decodeInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ips: pulumi.decodeInput(
        map['ips'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      namespaces: pulumi.decodeInput(
        map['namespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notGroups: pulumi.decodeInput(
        map['notGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notIps: pulumi.decodeInput(
        map['notIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notNamespaces: pulumi.decodeInput(
        map['notNamespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notUsers: pulumi.decodeInput(
        map['notUsers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      users: pulumi.decodeInput(
        map['users'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
