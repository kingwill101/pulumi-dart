// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dex_rule_targeted_test_data.dart';

class const GetZeroTrustDexRuleTargetedTest({
  /// The configuration object which contains the details for the WARP client to conduct the test.
  required final pulumi.Input<GetZeroTrustDexRuleTargetedTestData> data,
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> testId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data':
          pulumi.Input.mapInputValue<
            GetZeroTrustDexRuleTargetedTestData,
            Map<String, dynamic>
          >(data, (value) => value.toMap()),
      'enabled': enabled,
      'name': name,
      'testId': testId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeObjectInput(
        map['data'],
        GetZeroTrustDexRuleTargetedTestData.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      testId: pulumi.decodeInput(map['testId'], pulumi.decodeString),
    );
  }
}
