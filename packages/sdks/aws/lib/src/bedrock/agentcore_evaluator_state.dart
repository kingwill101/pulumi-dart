// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_evaluator_evaluator_config.dart';
import 'agentcore_evaluator_timeouts.dart';

/// Input properties used for looking up and filtering AgentcoreEvaluator resources.
class const AgentcoreEvaluatorState({
  /// Timestamp when the evaluator was created.
  final pulumi.Input<String?>? createdAt,

  /// Description of the evaluator. Length 1–200.
  final pulumi.Input<String?>? description,

  /// ARN of the evaluator.
  final pulumi.Input<String?>? evaluatorArn,

  /// Configuration that defines how the evaluator assesses agent performance. See `evaluatorConfig` below.
  final pulumi.Input<AgentcoreEvaluatorEvaluatorConfig?>? evaluatorConfig,

  /// Unique identifier of the evaluator.
  final pulumi.Input<String?>? evaluatorId,

  /// Name of the evaluator. Must match the pattern `^[a-zA-Z][a-zA-Z0-9_]{0,47}$`.
  final pulumi.Input<String?>? evaluatorName,

  /// ARN of a customer-managed KMS key used to encrypt the evaluator's sensitive data. Only symmetric encryption keys are supported.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Evaluation level that determines the scope of evaluation. Valid values: `TOOL_CALL`, `TRACE`, `SESSION`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? level,

  /// Whether the evaluator is locked because it is in use by an active online evaluation.
  final pulumi.Input<bool?>? lockedForModification,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Current status of the evaluator.
  final pulumi.Input<String?>? status,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<AgentcoreEvaluatorTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'description': ?description,
      'evaluatorArn': ?evaluatorArn,
      'evaluatorConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreEvaluatorEvaluatorConfig,
            Map<String, dynamic>
          >(evaluatorConfig, (value) => value.toMap()),
      'evaluatorId': ?evaluatorId,
      'evaluatorName': ?evaluatorName,
      'kmsKeyArn': ?kmsKeyArn,
      'level': ?level,
      'lockedForModification': ?lockedForModification,
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreEvaluatorTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      evaluatorArn: pulumi.decodeOptionalInput(
        map['evaluatorArn'],
        pulumi.decodeString,
      ),
      evaluatorConfig: pulumi.decodeOptionalObjectInput(
        map['evaluatorConfig'],
        AgentcoreEvaluatorEvaluatorConfig.fromMap,
      ),
      evaluatorId: pulumi.decodeOptionalInput(
        map['evaluatorId'],
        pulumi.decodeString,
      ),
      evaluatorName: pulumi.decodeOptionalInput(
        map['evaluatorName'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeString),
      lockedForModification: pulumi.decodeOptionalInput(
        map['lockedForModification'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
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
        AgentcoreEvaluatorTimeouts.fromMap,
      ),
    );
  }
}
