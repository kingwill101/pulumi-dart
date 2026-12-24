// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listGlobalRulestackFirewalls.
class const ListGlobalRulestackFirewallsResult({
  /// next link
  final String? nextLink,

  /// firewalls list
  final List<String>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nextLink': ?nextLink, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
