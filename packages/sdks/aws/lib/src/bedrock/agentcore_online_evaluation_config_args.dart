// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_online_evaluation_config_data_source_config.dart';
import 'agentcore_online_evaluation_config_evaluator.dart';
import 'agentcore_online_evaluation_config_rule.dart';
import 'agentcore_online_evaluation_config_timeouts.dart';

/// {@template pulumi_bedrock_agentcore_online_evaluation_config_agentcore_online_evaluation_config_args_doc}
/// The set of arguments for AgentcoreOnlineEvaluationConfig.
/// {@endtemplate}
/// {@macro pulumi_bedrock_agentcore_online_evaluation_config_agentcore_online_evaluation_config_args_doc}
class const AgentcoreOnlineEvaluationConfigArgs({
  /// Data source configuration specifying where to read agent traces. See `dataSourceConfig` Block below.
  required final pulumi.Input<AgentcoreOnlineEvaluationConfigDataSourceConfig>
  dataSourceConfig,

  /// Description of the online evaluation configuration.
  final pulumi.Input<String?>? description,

  /// Whether to enable the online evaluation configuration immediately upon creation.
  required final pulumi.Input<bool> enableOnCreate,

  /// ARN of the IAM role that grants permissions to read from CloudWatch logs, write evaluation results, and invoke Amazon Bedrock models for evaluation.
  required final pulumi.Input<String> evaluationExecutionRoleArn,

  /// List of evaluators to apply during online evaluation. Minimum 1, maximum 10. See `evaluator` Block below.
  required final pulumi.Input<List<AgentcoreOnlineEvaluationConfigEvaluator>>
  evaluators,

  /// Execution status to enable or disable the online evaluation. Valid values: `ENABLED`, `DISABLED`. Computed on create based on `enableOnCreate`.
  final pulumi.Input<String?>? executionStatus,

  /// Name of the online evaluation configuration. Must start with a letter and contain only alphanumeric characters and underscores, up to 48 characters.
  required final pulumi.Input<String> onlineEvaluationConfigName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Evaluation rule defining sampling configuration, filters, and session detection settings. See `rule` Block below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<AgentcoreOnlineEvaluationConfigRule> rule,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<AgentcoreOnlineEvaluationConfigTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSourceConfig':
          pulumi.Input.mapInputValue<
            AgentcoreOnlineEvaluationConfigDataSourceConfig,
            Map<String, dynamic>
          >(dataSourceConfig, (value) => value.toMap()),
      'description': ?description,
      'enableOnCreate': enableOnCreate,
      'evaluationExecutionRoleArn': evaluationExecutionRoleArn,
      'evaluators':
          pulumi.Input.mapInputValue<
            List<AgentcoreOnlineEvaluationConfigEvaluator>,
            List<Map<String, dynamic>>
          >(
            evaluators,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreOnlineEvaluationConfigEvaluator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'executionStatus': ?executionStatus,
      'onlineEvaluationConfigName': onlineEvaluationConfigName,
      'region': ?region,
      'rule':
          pulumi.Input.mapInputValue<
            AgentcoreOnlineEvaluationConfigRule,
            Map<String, dynamic>
          >(rule, (value) => value.toMap()),
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOnlineEvaluationConfigTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSourceConfig: pulumi.decodeObjectInput(
        map['dataSourceConfig'],
        AgentcoreOnlineEvaluationConfigDataSourceConfig.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enableOnCreate: pulumi.decodeInput(
        map['enableOnCreate'],
        pulumi.decodeBool,
      ),
      evaluationExecutionRoleArn: pulumi.decodeInput(
        map['evaluationExecutionRoleArn'],
        pulumi.decodeString,
      ),
      evaluators: pulumi.decodeInput(
        map['evaluators'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreOnlineEvaluationConfigEvaluator.fromMap,
        ),
      ),
      executionStatus: pulumi.decodeOptionalInput(
        map['executionStatus'],
        pulumi.decodeString,
      ),
      onlineEvaluationConfigName: pulumi.decodeInput(
        map['onlineEvaluationConfigName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rule: pulumi.decodeObjectInput(
        map['rule'],
        AgentcoreOnlineEvaluationConfigRule.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentcoreOnlineEvaluationConfigTimeouts.fromMap,
      ),
    );
  }
}
