// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dex_tests_result.dart';

/// Result data returned by getZeroTrustDexTests.
class const GetZeroTrustDexTestsInvokeResult({
  /// Unique identifier linked to an account.
  final String? accountId,

  /// Filter by test type.
  /// Available values: "http", "traceroute".
  final String? kind,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The items returned by the data source
  final List<GetZeroTrustDexTestsResult>? results,

  /// Filter by test name.
  final String? testName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'kind': ?kind,
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDexTestsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'testName': ?testName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetZeroTrustDexTestsResult.fromMap),
      ),
      testName: pulumi.decodeOptional(map['testName'], pulumi.decodeString),
    );
  }
}
