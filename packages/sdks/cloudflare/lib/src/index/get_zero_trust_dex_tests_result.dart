// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dex_tests_result_data.dart';
import 'get_zero_trust_dex_tests_result_target_policy.dart';

class const GetZeroTrustDexTestsResult({
  /// Date the test was created, in RFC 3339 format.
  required final pulumi.Input<String> created,

  /// The configuration object which contains the details for the WARP client to conduct the test.
  required final pulumi.Input<GetZeroTrustDexTestsResultData> data,

  /// Additional details about the test.
  required final pulumi.Input<String> description,

  /// Determines whether or not the test is active.
  required final pulumi.Input<bool> enabled,

  /// The unique identifier for the test.
  required final pulumi.Input<String> id,

  /// How often the test will run.
  required final pulumi.Input<String> interval,

  /// The name of the DEX test. Must be unique.
  required final pulumi.Input<String> name,

  /// DEX rules targeted by this test
  required final pulumi.Input<List<GetZeroTrustDexTestsResultTargetPolicy>>
  targetPolicies,
  required final pulumi.Input<bool> targeted,

  /// The unique identifier for the test.
  required final pulumi.Input<String> testId,

  /// Date the test was last updated, in RFC 3339 format.
  required final pulumi.Input<String> updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': created,
      'data':
          pulumi.Input.mapInputValue<
            GetZeroTrustDexTestsResultData,
            Map<String, dynamic>
          >(data, (value) => value.toMap()),
      'description': description,
      'enabled': enabled,
      'id': id,
      'interval': interval,
      'name': name,
      'targetPolicies':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustDexTestsResultTargetPolicy>,
            List<Map<String, dynamic>>
          >(
            targetPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDexTestsResultTargetPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targeted': targeted,
      'testId': testId,
      'updated': updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      data: pulumi.decodeObjectInput(
        map['data'],
        GetZeroTrustDexTestsResultData.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      targetPolicies: pulumi.decodeInput(
        map['targetPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDexTestsResultTargetPolicy.fromMap,
        ),
      ),
      targeted: pulumi.decodeInput(map['targeted'], pulumi.decodeBool),
      testId: pulumi.decodeInput(map['testId'], pulumi.decodeString),
      updated: pulumi.decodeInput(map['updated'], pulumi.decodeString),
    );
  }
}
