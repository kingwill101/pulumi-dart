// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dex_rule_targeted_test_data.dart';

class const ZeroTrustDexRuleTargetedTest({
  /// The configuration object which contains the details for the WARP client to conduct the test.
  final pulumi.Input<ZeroTrustDexRuleTargetedTestData?>? data,
  final pulumi.Input<bool?>? enabled,
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? testId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDexRuleTargetedTestData,
            Map<String, dynamic>
          >(data, (value) => value.toMap()),
      'enabled': ?enabled,
      'name': ?name,
      'testId': ?testId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeOptionalObjectInput(
        map['data'],
        ZeroTrustDexRuleTargetedTestData.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      testId: pulumi.decodeOptionalInput(map['testId'], pulumi.decodeString),
    );
  }
}
