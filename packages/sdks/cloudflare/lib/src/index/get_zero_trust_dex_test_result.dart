// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dex_test_data.dart';
import 'get_zero_trust_dex_test_filter.dart';
import 'get_zero_trust_dex_test_target_policy.dart';

/// Result data returned by getZeroTrustDexTest.
class const GetZeroTrustDexTestResult({
  /// Unique identifier linked to an account.
  final String? accountId,

  /// Date the test was created, in RFC 3339 format.
  final String? created,

  /// The configuration object which contains the details for the WARP client to conduct the test.
  final GetZeroTrustDexTestData? data,

  /// Additional details about the test.
  final String? description,

  /// The unique identifier for the test.
  final String? dexTestId,

  /// Determines whether or not the test is active.
  final bool? enabled,
  final GetZeroTrustDexTestFilter? filter,

  /// The unique identifier for the test.
  final String? id,

  /// How often the test will run.
  final String? interval,

  /// The name of the DEX test. Must be unique.
  final String? name,

  /// DEX rules targeted by this test
  final List<GetZeroTrustDexTestTargetPolicy>? targetPolicies,
  final bool? targeted,

  /// The unique identifier for the test.
  final String? testId,

  /// Date the test was last updated, in RFC 3339 format.
  final String? updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'created': ?created,
      'data': ?data?.toMap(),
      'description': ?description,
      'dexTestId': ?dexTestId,
      'enabled': ?enabled,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'interval': ?interval,
      'name': ?name,
      'targetPolicies': ?switch (targetPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDexTestTargetPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'targeted': ?targeted,
      'testId': ?testId,
      'updated': ?updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      data: pulumi.decodeNullableObject(
        map['data'],
        GetZeroTrustDexTestData.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dexTestId: pulumi.decodeOptional(map['dexTestId'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustDexTestFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interval: pulumi.decodeOptional(map['interval'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      targetPolicies: pulumi.decodeOptional(
        map['targetPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDexTestTargetPolicy.fromMap,
        ),
      ),
      targeted: pulumi.decodeOptional(map['targeted'], pulumi.decodeBool),
      testId: pulumi.decodeOptional(map['testId'], pulumi.decodeString),
      updated: pulumi.decodeOptional(map['updated'], pulumi.decodeString),
    );
  }
}
