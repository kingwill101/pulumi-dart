// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listFirewallPolicyIdpsSignaturesFilterValue.
class const ListFirewallPolicyIdpsSignaturesFilterValueResult({
  /// Describes the possible values
  final List<String>? filterValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filterValues': ?filterValues};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterValues: pulumi.decodeOptional(
        map['filterValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
