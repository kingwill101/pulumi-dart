// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dex_test_data.dart';
import 'zero_trust_dex_test_target_policy.dart';

/// Input properties used for looking up and filtering ZeroTrustDexTest resources.
class const ZeroTrustDexTestState({
  /// Unique identifier linked to an account.
  final pulumi.Input<String?>? accountId,

  /// The configuration object which contains the details for the WARP client to conduct the test.
  final pulumi.Input<ZeroTrustDexTestData?>? data,

  /// Additional details about the test.
  final pulumi.Input<String?>? description,

  /// Determines whether or not the test is active.
  final pulumi.Input<bool?>? enabled,

  /// How often the test will run.
  final pulumi.Input<String?>? interval,

  /// The name of the DEX test. Must be unique.
  final pulumi.Input<String?>? name,

  /// DEX rules targeted by this test
  final pulumi.Input<List<ZeroTrustDexTestTargetPolicy>?>? targetPolicies,
  final pulumi.Input<bool?>? targeted,

  /// The unique identifier for the test.
  final pulumi.Input<String?>? testId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'data':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDexTestData,
            Map<String, dynamic>
          >(data, (value) => value.toMap()),
      'description': ?description,
      'enabled': ?enabled,
      'interval': ?interval,
      'name': ?name,
      'targetPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDexTestTargetPolicy>,
            List<Map<String, dynamic>>
          >(
            targetPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDexTestTargetPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targeted': ?targeted,
      'testId': ?testId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeOptionalObjectInput(
        map['data'],
        ZeroTrustDexTestData.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      interval: pulumi.decodeOptionalInput(
        map['interval'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      targetPolicies: pulumi.decodeOptionalInput(
        map['targetPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDexTestTargetPolicy.fromMap,
        ),
      ),
      targeted: pulumi.decodeOptionalInput(map['targeted'], pulumi.decodeBool),
      testId: pulumi.decodeOptionalInput(map['testId'], pulumi.decodeString),
    );
  }
}
