// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_dex_tests_get_zero_trust_dex_tests_args_doc}
/// Arguments for getZeroTrustDexTests.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_dex_tests_get_zero_trust_dex_tests_args_doc}
class const GetZeroTrustDexTestsArgs({
  /// Unique identifier linked to an account.
  final pulumi.Input<String?>? accountId,

  /// Filter by test type.
  /// Available values: "http", "traceroute".
  final pulumi.Input<String?>? kind,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Filter by test name.
  final pulumi.Input<String?>? testName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'kind': ?kind,
      'maxItems': ?maxItems,
      'testName': ?testName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      testName: pulumi.decodeOptionalInput(
        map['testName'],
        pulumi.decodeString,
      ),
    );
  }
}
