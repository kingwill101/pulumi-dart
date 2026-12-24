// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_content_policy_rule_condition_info_type_condition_info_types.dart';

class const PreventionContentPolicyRuleConditionInfoTypeCondition({
  /// Match any info type.
  final pulumi.Input<Map<String, dynamic>?>? anyInfoType,

  /// List of info types to match.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionContentPolicyRuleConditionInfoTypeConditionInfoTypes?
  >?
  infoTypes,

  /// The minimum number of findings required for this condition to be met. Defaults to 1.
  final pulumi.Input<int?>? minCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyInfoType': ?anyInfoType,
      'infoTypes':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionContentPolicyRuleConditionInfoTypeConditionInfoTypes,
            Map<String, dynamic>
          >(infoTypes, (value) => value.toMap()),
      'minCount': ?minCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anyInfoType: pulumi.decodeOptionalInput(
        map['anyInfoType'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      infoTypes: pulumi.decodeOptionalObjectInput(
        map['infoTypes'],
        PreventionContentPolicyRuleConditionInfoTypeConditionInfoTypes.fromMap,
      ),
      minCount: pulumi.decodeOptionalInput(map['minCount'], pulumi.decodeInt),
    );
  }
}
