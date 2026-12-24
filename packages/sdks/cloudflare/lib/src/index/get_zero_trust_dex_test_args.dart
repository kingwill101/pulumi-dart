// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dex_test_filter.dart';
import 'get_zero_trust_dex_test_target_policy.dart';

/// {@template pulumi_index_get_zero_trust_dex_test_get_zero_trust_dex_test_args_doc}
/// Arguments for getZeroTrustDexTest.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_dex_test_get_zero_trust_dex_test_args_doc}
class const GetZeroTrustDexTestArgs({
  /// Unique identifier linked to an account.
  final pulumi.Input<String?>? accountId,

  /// The unique identifier for the test.
  final pulumi.Input<String?>? dexTestId,
  final pulumi.Input<GetZeroTrustDexTestFilter?>? filter,

  /// DEX rules targeted by this test
  final pulumi.Input<List<GetZeroTrustDexTestTargetPolicy>?>? targetPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'dexTestId': ?dexTestId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustDexTestFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'targetPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetZeroTrustDexTestTargetPolicy>,
            List<Map<String, dynamic>>
          >(
            targetPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDexTestTargetPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      dexTestId: pulumi.decodeOptionalInput(
        map['dexTestId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustDexTestFilter.fromMap,
      ),
      targetPolicies: pulumi.decodeOptionalInput(
        map['targetPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDexTestTargetPolicy.fromMap,
        ),
      ),
    );
  }
}
