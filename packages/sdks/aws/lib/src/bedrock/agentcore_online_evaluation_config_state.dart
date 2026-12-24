// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_online_evaluation_config_data_source_config.dart';
import 'agentcore_online_evaluation_config_evaluator.dart';
import 'agentcore_online_evaluation_config_output_config.dart';
import 'agentcore_online_evaluation_config_rule.dart';
import 'agentcore_online_evaluation_config_timeouts.dart';

/// Input properties used for looking up and filtering AgentcoreOnlineEvaluationConfig resources.
class const AgentcoreOnlineEvaluationConfigState({
  /// Data source configuration specifying where to read agent traces. See `dataSourceConfig` Block below.
  final pulumi.Input<AgentcoreOnlineEvaluationConfigDataSourceConfig?>?
  dataSourceConfig,

  /// Description of the online evaluation configuration.
  final pulumi.Input<String?>? description,

  /// Whether to enable the online evaluation configuration immediately upon creation.
  final pulumi.Input<bool?>? enableOnCreate,

  /// ARN of the IAM role that grants permissions to read from CloudWatch logs, write evaluation results, and invoke Amazon Bedrock models for evaluation.
  final pulumi.Input<String?>? evaluationExecutionRoleArn,

  /// List of evaluators to apply during online evaluation. Minimum 1, maximum 10. See `evaluator` Block below.
  final pulumi.Input<List<AgentcoreOnlineEvaluationConfigEvaluator>?>?
  evaluators,

  /// Execution status to enable or disable the online evaluation. Valid values: `ENABLED`, `DISABLED`. Computed on create based on `enableOnCreate`.
  final pulumi.Input<String?>? executionStatus,

  /// ARN of the online evaluation configuration.
  final pulumi.Input<String?>? onlineEvaluationConfigArn,

  /// Unique identifier of the online evaluation configuration.
  final pulumi.Input<String?>? onlineEvaluationConfigId,

  /// Name of the online evaluation configuration. Must start with a letter and contain only alphanumeric characters and underscores, up to 48 characters.
  final pulumi.Input<String?>? onlineEvaluationConfigName,

  /// Configuration specifying where evaluation results are written. See `outputConfig` Block below.
  final pulumi.Input<List<AgentcoreOnlineEvaluationConfigOutputConfig>?>?
  outputConfigs,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Evaluation rule defining sampling configuration, filters, and session detection settings. See `rule` Block below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<AgentcoreOnlineEvaluationConfigRule?>? rule,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<AgentcoreOnlineEvaluationConfigTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOnlineEvaluationConfigDataSourceConfig,
            Map<String, dynamic>
          >(dataSourceConfig, (value) => value.toMap()),
      'description': ?description,
      'enableOnCreate': ?enableOnCreate,
      'evaluationExecutionRoleArn': ?evaluationExecutionRoleArn,
      'evaluators':
          ?pulumi.Input.mapOptionalInputValue<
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
      'onlineEvaluationConfigArn': ?onlineEvaluationConfigArn,
      'onlineEvaluationConfigId': ?onlineEvaluationConfigId,
      'onlineEvaluationConfigName': ?onlineEvaluationConfigName,
      'outputConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreOnlineEvaluationConfigOutputConfig>,
            List<Map<String, dynamic>>
          >(
            outputConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreOnlineEvaluationConfigOutputConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'rule':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOnlineEvaluationConfigRule,
            Map<String, dynamic>
          >(rule, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOnlineEvaluationConfigTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSourceConfig: pulumi.decodeOptionalObjectInput(
        map['dataSourceConfig'],
        AgentcoreOnlineEvaluationConfigDataSourceConfig.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enableOnCreate: pulumi.decodeOptionalInput(
        map['enableOnCreate'],
        pulumi.decodeBool,
      ),
      evaluationExecutionRoleArn: pulumi.decodeOptionalInput(
        map['evaluationExecutionRoleArn'],
        pulumi.decodeString,
      ),
      evaluators: pulumi.decodeOptionalInput(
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
      onlineEvaluationConfigArn: pulumi.decodeOptionalInput(
        map['onlineEvaluationConfigArn'],
        pulumi.decodeString,
      ),
      onlineEvaluationConfigId: pulumi.decodeOptionalInput(
        map['onlineEvaluationConfigId'],
        pulumi.decodeString,
      ),
      onlineEvaluationConfigName: pulumi.decodeOptionalInput(
        map['onlineEvaluationConfigName'],
        pulumi.decodeString,
      ),
      outputConfigs: pulumi.decodeOptionalInput(
        map['outputConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreOnlineEvaluationConfigOutputConfig.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rule: pulumi.decodeOptionalObjectInput(
        map['rule'],
        AgentcoreOnlineEvaluationConfigRule.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentcoreOnlineEvaluationConfigTimeouts.fromMap,
      ),
    );
  }
}
