// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipe_target_parameters_batch_job_parameters.dart';
import 'pipe_target_parameters_cloudwatch_logs_parameters.dart';
import 'pipe_target_parameters_ecs_task_parameters.dart';
import 'pipe_target_parameters_eventbridge_event_bus_parameters.dart';
import 'pipe_target_parameters_http_parameters.dart';
import 'pipe_target_parameters_kinesis_stream_parameters.dart';
import 'pipe_target_parameters_lambda_function_parameters.dart';
import 'pipe_target_parameters_redshift_data_parameters.dart';
import 'pipe_target_parameters_sagemaker_pipeline_parameters.dart';
import 'pipe_target_parameters_sqs_queue_parameters.dart';
import 'pipe_target_parameters_step_function_state_machine_parameters.dart';

class const PipeTargetParameters({
  /// Parameters for using an AWS Batch job as a target. See `batchJobParameters` Block for details.
  final pulumi.Input<PipeTargetParametersBatchJobParameters?>?
  batchJobParameters,

  /// Parameters for using a CloudWatch Logs log stream as a target. See `cloudwatchLogsParameters` Block for details.
  final pulumi.Input<PipeTargetParametersCloudwatchLogsParameters?>?
  cloudwatchLogsParameters,

  /// Parameters for using an Amazon ECS task as a target. See `ecsTaskParameters` Block for details.
  final pulumi.Input<PipeTargetParametersEcsTaskParameters?>? ecsTaskParameters,

  /// Parameters for using an EventBridge event bus as a target. See `eventbridgeEventBusParameters` Block for details.
  final pulumi.Input<PipeTargetParametersEventbridgeEventBusParameters?>?
  eventbridgeEventBusParameters,

  /// Custom parameters used when the target is an API Gateway REST API or EventBridge ApiDestination. See `target_parameters.http_parameters` Block for details.
  final pulumi.Input<PipeTargetParametersHttpParameters?>? httpParameters,

  /// Valid JSON text passed to the target. In this case, nothing from the event itself is passed to the target. Maximum length of 8192 characters.
  final pulumi.Input<String?>? inputTemplate,

  /// Parameters for using a Kinesis stream as a target. See `target_parameters.kinesis_stream_parameters` Block for details.
  final pulumi.Input<PipeTargetParametersKinesisStreamParameters?>?
  kinesisStreamParameters,

  /// Parameters for using a Lambda function as a target. See `lambdaFunctionParameters` Block for details.
  final pulumi.Input<PipeTargetParametersLambdaFunctionParameters?>?
  lambdaFunctionParameters,

  /// Custom parameters used when the target is an Amazon Redshift cluster to invoke the Amazon Redshift Data API BatchExecuteStatement. See `redshiftDataParameters` Block for details.
  final pulumi.Input<PipeTargetParametersRedshiftDataParameters?>?
  redshiftDataParameters,

  /// Parameters for using a SageMaker AI pipeline as a target. See `sagemakerPipelineParameters` Block for details.
  final pulumi.Input<PipeTargetParametersSagemakerPipelineParameters?>?
  sagemakerPipelineParameters,

  /// Parameters for using an Amazon SQS stream as a target. See `target_parameters.sqs_queue_parameters` Block for details.
  final pulumi.Input<PipeTargetParametersSqsQueueParameters?>?
  sqsQueueParameters,

  /// Parameters for using a Step Functions state machine as a target. See `stepFunctionStateMachineParameters` Block for details.
  final pulumi.Input<PipeTargetParametersStepFunctionStateMachineParameters?>?
  stepFunctionStateMachineParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchJobParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeTargetParametersBatchJobParameters,
            Map<String, dynamic>
          >(batchJobParameters, (value) => value.toMap()),
      'cloudwatchLogsParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeTargetParametersCloudwatchLogsParameters,
            Map<String, dynamic>
          >(cloudwatchLogsParameters, (value) => value.toMap()),
      'ecsTaskParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeTargetParametersEcsTaskParameters,
            Map<String, dynamic>
          >(ecsTaskParameters, (value) => value.toMap()),
      'eventbridgeEventBusParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeTargetParametersEventbridgeEventBusParameters,
            Map<String, dynamic>
          >(eventbridgeEventBusParameters, (value) => value.toMap()),
      'httpParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeTargetParametersHttpParameters,
            Map<String, dynamic>
          >(httpParameters, (value) => value.toMap()),
      'inputTemplate': ?inputTemplate,
      'kinesisStreamParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeTargetParametersKinesisStreamParameters,
            Map<String, dynamic>
          >(kinesisStreamParameters, (value) => value.toMap()),
      'lambdaFunctionParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeTargetParametersLambdaFunctionParameters,
            Map<String, dynamic>
          >(lambdaFunctionParameters, (value) => value.toMap()),
      'redshiftDataParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeTargetParametersRedshiftDataParameters,
            Map<String, dynamic>
          >(redshiftDataParameters, (value) => value.toMap()),
      'sagemakerPipelineParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeTargetParametersSagemakerPipelineParameters,
            Map<String, dynamic>
          >(sagemakerPipelineParameters, (value) => value.toMap()),
      'sqsQueueParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeTargetParametersSqsQueueParameters,
            Map<String, dynamic>
          >(sqsQueueParameters, (value) => value.toMap()),
      'stepFunctionStateMachineParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeTargetParametersStepFunctionStateMachineParameters,
            Map<String, dynamic>
          >(stepFunctionStateMachineParameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchJobParameters: pulumi.decodeOptionalObjectInput(
        map['batchJobParameters'],
        PipeTargetParametersBatchJobParameters.fromMap,
      ),
      cloudwatchLogsParameters: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLogsParameters'],
        PipeTargetParametersCloudwatchLogsParameters.fromMap,
      ),
      ecsTaskParameters: pulumi.decodeOptionalObjectInput(
        map['ecsTaskParameters'],
        PipeTargetParametersEcsTaskParameters.fromMap,
      ),
      eventbridgeEventBusParameters: pulumi.decodeOptionalObjectInput(
        map['eventbridgeEventBusParameters'],
        PipeTargetParametersEventbridgeEventBusParameters.fromMap,
      ),
      httpParameters: pulumi.decodeOptionalObjectInput(
        map['httpParameters'],
        PipeTargetParametersHttpParameters.fromMap,
      ),
      inputTemplate: pulumi.decodeOptionalInput(
        map['inputTemplate'],
        pulumi.decodeString,
      ),
      kinesisStreamParameters: pulumi.decodeOptionalObjectInput(
        map['kinesisStreamParameters'],
        PipeTargetParametersKinesisStreamParameters.fromMap,
      ),
      lambdaFunctionParameters: pulumi.decodeOptionalObjectInput(
        map['lambdaFunctionParameters'],
        PipeTargetParametersLambdaFunctionParameters.fromMap,
      ),
      redshiftDataParameters: pulumi.decodeOptionalObjectInput(
        map['redshiftDataParameters'],
        PipeTargetParametersRedshiftDataParameters.fromMap,
      ),
      sagemakerPipelineParameters: pulumi.decodeOptionalObjectInput(
        map['sagemakerPipelineParameters'],
        PipeTargetParametersSagemakerPipelineParameters.fromMap,
      ),
      sqsQueueParameters: pulumi.decodeOptionalObjectInput(
        map['sqsQueueParameters'],
        PipeTargetParametersSqsQueueParameters.fromMap,
      ),
      stepFunctionStateMachineParameters: pulumi.decodeOptionalObjectInput(
        map['stepFunctionStateMachineParameters'],
        PipeTargetParametersStepFunctionStateMachineParameters.fromMap,
      ),
    );
  }
}
