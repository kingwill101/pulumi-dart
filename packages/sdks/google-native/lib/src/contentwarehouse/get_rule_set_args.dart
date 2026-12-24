// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_contentwarehouse_v1_get_rule_set_args_doc}
/// Arguments for getRuleSet.
/// {@endtemplate}
/// {@macro pulumi_contentwarehouse_v1_get_rule_set_args_doc}
class const GetRuleSetArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> ruleSetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'ruleSetId': ruleSetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      ruleSetId: pulumi.decodeInput(map['ruleSetId'], pulumi.decodeString),
    );
  }
}
