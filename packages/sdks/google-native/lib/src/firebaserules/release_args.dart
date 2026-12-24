// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firebaserules_v1_release_args_doc}
/// The set of arguments for Release.
/// {@endtemplate}
/// {@macro pulumi_firebaserules_v1_release_args_doc}
class const ReleaseArgs({
  /// Format: `projects/{project_id}/releases/{release_id}`
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Name of the `Ruleset` referred to by this `Release`. The `Ruleset` must exist for the `Release` to be created.
  required final pulumi.Input<String> rulesetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'project': ?project,
      'rulesetName': rulesetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rulesetName: pulumi.decodeInput(map['rulesetName'], pulumi.decodeString),
    );
  }
}
