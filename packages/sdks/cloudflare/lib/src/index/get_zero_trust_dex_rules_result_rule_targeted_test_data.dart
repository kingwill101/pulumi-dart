// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDexRulesResultRuleTargetedTestData({
  /// The desired endpoint to test.
  required final pulumi.Input<String> host,

  /// The type of test.
  /// Available values: "http", "traceroute".
  required final pulumi.Input<String> kind,

  /// The HTTP request method type.
  /// Available values: "GET".
  required final pulumi.Input<String> method,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'host': host, 'kind': kind, 'method': method};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
    );
  }
}
