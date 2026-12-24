// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firebaserules_v1_get_ruleset_args_doc}
/// Arguments for getRuleset.
/// {@endtemplate}
/// {@macro pulumi_firebaserules_v1_get_ruleset_args_doc}
class const GetRulesetArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> rulesetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'rulesetId': rulesetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rulesetId: pulumi.decodeInput(map['rulesetId'], pulumi.decodeString),
    );
  }
}
