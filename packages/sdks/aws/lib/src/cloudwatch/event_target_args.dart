// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_target_appsync_target.dart';
import 'event_target_batch_target.dart';
import 'event_target_dead_letter_config.dart';
import 'event_target_ecs_target.dart';
import 'event_target_http_target.dart';
import 'event_target_input_transformer.dart';
import 'event_target_kinesis_target.dart';
import 'event_target_redshift_target.dart';
import 'event_target_retry_policy.dart';
import 'event_target_run_command_target.dart';
import 'event_target_sagemaker_pipeline_target.dart';
import 'event_target_sqs_target.dart';

/// {@template pulumi_cloudwatch_event_target_event_target_args_doc}
/// The set of arguments for EventTarget.
/// {@endtemplate}
/// {@macro pulumi_cloudwatch_event_target_event_target_args_doc}
class const EventTargetArgs({
  /// Parameters used when you are using the rule to invoke an AppSync GraphQL API mutation. Documented below. A maximum of 1 are allowed.
  final pulumi.Input<EventTargetAppsyncTarget?>? appsyncTarget,

  /// ARN of the target.
  required final pulumi.Input<String> arn,

  /// Parameters used when you are using the rule to invoke an Amazon Batch Job. Documented below. A maximum of 1 are allowed.
  final pulumi.Input<EventTargetBatchTarget?>? batchTarget,

  /// Parameters used when you are providing a dead letter config. Documented below. A maximum of 1 are allowed.
  final pulumi.Input<EventTargetDeadLetterConfig?>? deadLetterConfig,

  /// Parameters used when you are using the rule to invoke Amazon ECS Task. Documented below. A maximum of 1 are allowed.
  final pulumi.Input<EventTargetEcsTarget?>? ecsTarget,

  /// The name or ARN of the event bus to associate with the rule.
  /// If you omit this, the `default` event bus is used.
  final pulumi.Input<String?>? eventBusName,

  /// Used to delete managed rules created by AWS. Defaults to `false`.
  final pulumi.Input<bool?>? forceDestroy,

  /// Parameters used when you are using the rule to invoke an API Gateway REST endpoint. Documented below. A maximum of 1 is allowed.
  final pulumi.Input<EventTargetHttpTarget?>? httpTarget,

  /// Valid JSON text passed to the target. Conflicts with `inputPath` and `inputTransformer`.
  final pulumi.Input<String?>? input,

  /// The value of the [JSONPath](http://goessner.net/articles/JsonPath/) that is used for extracting part of the matched event when passing it to the target. Conflicts with `input` and `inputTransformer`.
  final pulumi.Input<String?>? inputPath,

  /// Parameters used when you are providing a custom input to a target based on certain event data. Conflicts with `input` and `inputPath`.
  final pulumi.Input<EventTargetInputTransformer?>? inputTransformer,

  /// Parameters used when you are using the rule to invoke an Amazon Kinesis Stream. Documented below. A maximum of 1 are allowed.
  final pulumi.Input<EventTargetKinesisTarget?>? kinesisTarget,

  /// Parameters used when you are using the rule to invoke an Amazon Redshift Statement. Documented below. A maximum of 1 are allowed.
  final pulumi.Input<EventTargetRedshiftTarget?>? redshiftTarget,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Parameters used when you are providing retry policies. Documented below. A maximum of 1 are allowed.
  final pulumi.Input<EventTargetRetryPolicy?>? retryPolicy,

  /// ARN of the IAM role to be used for this target when the rule is triggered. Required if `ecsTarget` is used or target in `arn` is EC2 instance, Kinesis data stream, Step Functions state machine, or Event Bus in different account or region.
  final pulumi.Input<String?>? roleArn,

  /// The name of the rule you want to add targets to.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> rule,

  /// Parameters used when you are using the rule to invoke Amazon EC2 Run Command. Documented below. A maximum of 5 are allowed.
  final pulumi.Input<List<EventTargetRunCommandTarget>?>? runCommandTargets,

  /// Parameters used when you are using the rule to invoke an Amazon SageMaker AI Pipeline. Documented below. A maximum of 1 are allowed.
  final pulumi.Input<EventTargetSagemakerPipelineTarget?>?
  sagemakerPipelineTarget,

  /// Parameters used when you are using the rule to invoke an Amazon SQS Queue. Documented below. A maximum of 1 are allowed.
  final pulumi.Input<EventTargetSqsTarget?>? sqsTarget,

  /// The unique target assignment ID. If missing, will generate a random, unique ID.
  final pulumi.Input<String?>? targetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appsyncTarget':
          ?pulumi.Input.mapOptionalInputValue<
            EventTargetAppsyncTarget,
            Map<String, dynamic>
          >(appsyncTarget, (value) => value.toMap()),
      'arn': arn,
      'batchTarget':
          ?pulumi.Input.mapOptionalInputValue<
            EventTargetBatchTarget,
            Map<String, dynamic>
          >(batchTarget, (value) => value.toMap()),
      'deadLetterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EventTargetDeadLetterConfig,
            Map<String, dynamic>
          >(deadLetterConfig, (value) => value.toMap()),
      'ecsTarget':
          ?pulumi.Input.mapOptionalInputValue<
            EventTargetEcsTarget,
            Map<String, dynamic>
          >(ecsTarget, (value) => value.toMap()),
      'eventBusName': ?eventBusName,
      'forceDestroy': ?forceDestroy,
      'httpTarget':
          ?pulumi.Input.mapOptionalInputValue<
            EventTargetHttpTarget,
            Map<String, dynamic>
          >(httpTarget, (value) => value.toMap()),
      'input': ?input,
      'inputPath': ?inputPath,
      'inputTransformer':
          ?pulumi.Input.mapOptionalInputValue<
            EventTargetInputTransformer,
            Map<String, dynamic>
          >(inputTransformer, (value) => value.toMap()),
      'kinesisTarget':
          ?pulumi.Input.mapOptionalInputValue<
            EventTargetKinesisTarget,
            Map<String, dynamic>
          >(kinesisTarget, (value) => value.toMap()),
      'redshiftTarget':
          ?pulumi.Input.mapOptionalInputValue<
            EventTargetRedshiftTarget,
            Map<String, dynamic>
          >(redshiftTarget, (value) => value.toMap()),
      'region': ?region,
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            EventTargetRetryPolicy,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
      'roleArn': ?roleArn,
      'rule': rule,
      'runCommandTargets':
          ?pulumi.Input.mapOptionalInputValue<
            List<EventTargetRunCommandTarget>,
            List<Map<String, dynamic>>
          >(
            runCommandTargets,
            (value) =>
                pulumi.Input.encodeList<
                  EventTargetRunCommandTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sagemakerPipelineTarget':
          ?pulumi.Input.mapOptionalInputValue<
            EventTargetSagemakerPipelineTarget,
            Map<String, dynamic>
          >(sagemakerPipelineTarget, (value) => value.toMap()),
      'sqsTarget':
          ?pulumi.Input.mapOptionalInputValue<
            EventTargetSqsTarget,
            Map<String, dynamic>
          >(sqsTarget, (value) => value.toMap()),
      'targetId': ?targetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appsyncTarget: pulumi.decodeOptionalObjectInput(
        map['appsyncTarget'],
        EventTargetAppsyncTarget.fromMap,
      ),
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      batchTarget: pulumi.decodeOptionalObjectInput(
        map['batchTarget'],
        EventTargetBatchTarget.fromMap,
      ),
      deadLetterConfig: pulumi.decodeOptionalObjectInput(
        map['deadLetterConfig'],
        EventTargetDeadLetterConfig.fromMap,
      ),
      ecsTarget: pulumi.decodeOptionalObjectInput(
        map['ecsTarget'],
        EventTargetEcsTarget.fromMap,
      ),
      eventBusName: pulumi.decodeOptionalInput(
        map['eventBusName'],
        pulumi.decodeString,
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      httpTarget: pulumi.decodeOptionalObjectInput(
        map['httpTarget'],
        EventTargetHttpTarget.fromMap,
      ),
      input: pulumi.decodeOptionalInput(map['input'], pulumi.decodeString),
      inputPath: pulumi.decodeOptionalInput(
        map['inputPath'],
        pulumi.decodeString,
      ),
      inputTransformer: pulumi.decodeOptionalObjectInput(
        map['inputTransformer'],
        EventTargetInputTransformer.fromMap,
      ),
      kinesisTarget: pulumi.decodeOptionalObjectInput(
        map['kinesisTarget'],
        EventTargetKinesisTarget.fromMap,
      ),
      redshiftTarget: pulumi.decodeOptionalObjectInput(
        map['redshiftTarget'],
        EventTargetRedshiftTarget.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        EventTargetRetryPolicy.fromMap,
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      rule: pulumi.decodeInput(map['rule'], pulumi.decodeString),
      runCommandTargets: pulumi.decodeOptionalInput(
        map['runCommandTargets'],
        (value) =>
            pulumi.decodeObjectList(value, EventTargetRunCommandTarget.fromMap),
      ),
      sagemakerPipelineTarget: pulumi.decodeOptionalObjectInput(
        map['sagemakerPipelineTarget'],
        EventTargetSagemakerPipelineTarget.fromMap,
      ),
      sqsTarget: pulumi.decodeOptionalObjectInput(
        map['sqsTarget'],
        EventTargetSqsTarget.fromMap,
      ),
      targetId: pulumi.decodeOptionalInput(
        map['targetId'],
        pulumi.decodeString,
      ),
    );
  }
}
