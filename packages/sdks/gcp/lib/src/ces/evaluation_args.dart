// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_golden.dart';
import 'evaluation_scenario.dart';

/// {@template pulumi_ces_evaluation_evaluation_args_doc}
/// The set of arguments for Evaluation.
/// {@endtemplate}
/// {@macro pulumi_ces_evaluation_evaluation_args_doc}
class const EvaluationArgs({
  /// (Required)
  required final pulumi.Input<String> app,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User-defined description of the evaluation.
  final pulumi.Input<String?>? description,

  /// User-defined display name of the evaluation.
  required final pulumi.Input<String> displayName,

  /// The ID to use for the evaluation, which will become the final component of
  /// the evaluation's resource name. If not provided, a unique ID will be
  /// automatically assigned for the evaluation.
  required final pulumi.Input<String> evaluationId,

  /// Golden input.
  /// Structure is documented below.
  final pulumi.Input<EvaluationGolden?>? golden,

  /// (Required)
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Scenario input.
  /// Structure is documented below.
  final pulumi.Input<EvaluationScenario?>? scenario,

  /// User defined tags to categorize the evaluation.
  final pulumi.Input<List<String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'app': app,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': displayName,
      'evaluationId': evaluationId,
      'golden':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationGolden,
            Map<String, dynamic>
          >(golden, (value) => value.toMap()),
      'location': location,
      'project': ?project,
      'scenario':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationScenario,
            Map<String, dynamic>
          >(scenario, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      app: pulumi.decodeInput(map['app'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      evaluationId: pulumi.decodeInput(
        map['evaluationId'],
        pulumi.decodeString,
      ),
      golden: pulumi.decodeOptionalObjectInput(
        map['golden'],
        EvaluationGolden.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      scenario: pulumi.decodeOptionalObjectInput(
        map['scenario'],
        EvaluationScenario.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
