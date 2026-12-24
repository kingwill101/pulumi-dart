// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dex_test_data.dart';
import 'zero_trust_dex_test_target_policy.dart';

/// {@template pulumi_index_zero_trust_dex_test_zero_trust_dex_test_args_doc}
/// The set of arguments for ZeroTrustDexTest.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_dex_test_zero_trust_dex_test_args_doc}
class const ZeroTrustDexTestArgs({
  /// Unique identifier linked to an account.
  required final pulumi.Input<String> accountId,

  /// The configuration object which contains the details for the WARP client to conduct the test.
  required final pulumi.Input<ZeroTrustDexTestData> data,

  /// Additional details about the test.
  final pulumi.Input<String?>? description,

  /// Determines whether or not the test is active.
  required final pulumi.Input<bool> enabled,

  /// How often the test will run.
  required final pulumi.Input<String> interval,

  /// The name of the DEX test. Must be unique.
  required final pulumi.Input<String> name,

  /// DEX rules targeted by this test
  final pulumi.Input<List<ZeroTrustDexTestTargetPolicy>?>? targetPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'data':
          pulumi.Input.mapInputValue<
            ZeroTrustDexTestData,
            Map<String, dynamic>
          >(data, (value) => value.toMap()),
      'description': ?description,
      'enabled': enabled,
      'interval': interval,
      'name': name,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      data: pulumi.decodeObjectInput(map['data'], ZeroTrustDexTestData.fromMap),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      targetPolicies: pulumi.decodeOptionalInput(
        map['targetPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDexTestTargetPolicy.fromMap,
        ),
      ),
    );
  }
}
