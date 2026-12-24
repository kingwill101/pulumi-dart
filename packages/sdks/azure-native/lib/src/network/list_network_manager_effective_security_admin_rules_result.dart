// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listNetworkManagerEffectiveSecurityAdminRules.
class const ListNetworkManagerEffectiveSecurityAdminRulesResult({
  /// When present, the value can be passed to a subsequent query call (together with the same query and scopes used in the current request) to retrieve the next page of data.
  final String? skipToken,

  /// Gets a page of NetworkManagerEffectiveSecurityAdminRules
  final List<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'skipToken': ?skipToken, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      skipToken: pulumi.decodeOptional(map['skipToken'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
