// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_policy_policy_detail_exclusion_rules_amis.dart';

class const LifecyclePolicyPolicyDetailExclusionRules({
  /// Lists configuration values that apply to AMIs that Image Builder should exclude from the lifecycle action. Detailed below.
  final pulumi.Input<LifecyclePolicyPolicyDetailExclusionRulesAmis?>? amis,

  /// Contains a list of tags that Image Builder uses to skip lifecycle actions for Image Builder image resources that have them.
  final pulumi.Input<Map<String, String>?>? tagMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amis':
          ?pulumi.Input.mapOptionalInputValue<
            LifecyclePolicyPolicyDetailExclusionRulesAmis,
            Map<String, dynamic>
          >(amis, (value) => value.toMap()),
      'tagMap': ?tagMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amis: pulumi.decodeOptionalObjectInput(
        map['amis'],
        LifecyclePolicyPolicyDetailExclusionRulesAmis.fromMap,
      ),
      tagMap: pulumi.decodeOptionalInput(
        map['tagMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
