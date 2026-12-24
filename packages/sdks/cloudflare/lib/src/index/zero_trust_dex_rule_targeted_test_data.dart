// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustDexRuleTargetedTestData({
  /// The desired endpoint to test.
  final pulumi.Input<String?>? host,

  /// The type of test.
  /// Available values: "http", "traceroute".
  final pulumi.Input<String?>? kind,

  /// The HTTP request method type.
  /// Available values: "GET".
  final pulumi.Input<String?>? method,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'host': ?host, 'kind': ?kind, 'method': ?method};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
    );
  }
}
