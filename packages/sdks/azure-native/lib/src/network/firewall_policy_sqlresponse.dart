// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL Settings in Firewall Policy.
class const FirewallPolicySQLResponse({
  /// A flag to indicate if SQL Redirect traffic filtering is enabled. Turning on the flag requires no rule using port 11000-11999.
  final pulumi.Input<bool?>? allowSqlRedirect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowSqlRedirect': ?allowSqlRedirect};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowSqlRedirect: pulumi.decodeOptionalInput(
        map['allowSqlRedirect'],
        pulumi.decodeBool,
      ),
    );
  }
}
