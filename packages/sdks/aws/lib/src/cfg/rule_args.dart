// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_evaluation_mode.dart';
import 'rule_scope.dart';
import 'rule_source.dart';

/// {@template pulumi_cfg_rule_rule_args_doc}
/// The set of arguments for Rule.
/// {@endtemplate}
/// {@macro pulumi_cfg_rule_rule_args_doc}
class const RuleArgs({
  /// Description of the rule
  final pulumi.Input<String?>? description,

  /// The modes the Config rule can be evaluated in. See Evaluation Mode for more details.
  final pulumi.Input<List<RuleEvaluationMode>?>? evaluationModes,

  /// A string in JSON format that is passed to the AWS Config rule Lambda function.
  final pulumi.Input<String?>? inputParameters,

  /// The maximum frequency with which AWS Config runs evaluations for a rule.
  final pulumi.Input<String?>? maximumExecutionFrequency,

  /// The name of the rule
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Scope defines which resources can trigger an evaluation for the rule. See Scope Below.
  final pulumi.Input<RuleScope?>? scope,

  /// Source specifies the rule owner, the rule identifier, and the notifications that cause the function to evaluate your AWS resources. See Source Below.
  required final pulumi.Input<RuleSource> source,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'evaluationModes':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuleEvaluationMode>,
            List<Map<String, dynamic>>
          >(
            evaluationModes,
            (value) =>
                pulumi.Input.encodeList<
                  RuleEvaluationMode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inputParameters': ?inputParameters,
      'maximumExecutionFrequency': ?maximumExecutionFrequency,
      'name': ?name,
      'region': ?region,
      'scope':
          ?pulumi.Input.mapOptionalInputValue<RuleScope, Map<String, dynamic>>(
            scope,
            (value) => value.toMap(),
          ),
      'source': pulumi.Input.mapInputValue<RuleSource, Map<String, dynamic>>(
        source,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      evaluationModes: pulumi.decodeOptionalInput(
        map['evaluationModes'],
        (value) => pulumi.decodeObjectList(value, RuleEvaluationMode.fromMap),
      ),
      inputParameters: pulumi.decodeOptionalInput(
        map['inputParameters'],
        pulumi.decodeString,
      ),
      maximumExecutionFrequency: pulumi.decodeOptionalInput(
        map['maximumExecutionFrequency'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scope: pulumi.decodeOptionalObjectInput(map['scope'], RuleScope.fromMap),
      source: pulumi.decodeObjectInput(map['source'], RuleSource.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
