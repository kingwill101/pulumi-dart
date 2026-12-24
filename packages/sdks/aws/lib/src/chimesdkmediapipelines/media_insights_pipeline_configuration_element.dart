// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'media_insights_pipeline_configuration_element_amazon_transcribe_call_analytics_processor_configuration.dart';
import 'media_insights_pipeline_configuration_element_amazon_transcribe_processor_configuration.dart';
import 'media_insights_pipeline_configuration_element_kinesis_data_stream_sink_configuration.dart';
import 'media_insights_pipeline_configuration_element_lambda_function_sink_configuration.dart';
import 'media_insights_pipeline_configuration_element_s3_recording_sink_configuration.dart';
import 'media_insights_pipeline_configuration_element_sns_topic_sink_configuration.dart';
import 'media_insights_pipeline_configuration_element_sqs_queue_sink_configuration.dart';
import 'media_insights_pipeline_configuration_element_voice_analytics_processor_configuration.dart';

class const MediaInsightsPipelineConfigurationElement({
  /// Configuration for Amazon Transcribe Call Analytics processor.
  final pulumi.Input<
    MediaInsightsPipelineConfigurationElementAmazonTranscribeCallAnalyticsProcessorConfiguration?
  >?
  amazonTranscribeCallAnalyticsProcessorConfiguration,

  /// Configuration for Amazon Transcribe processor.
  final pulumi.Input<
    MediaInsightsPipelineConfigurationElementAmazonTranscribeProcessorConfiguration?
  >?
  amazonTranscribeProcessorConfiguration,

  /// Configuration for Kinesis Data Stream sink.
  final pulumi.Input<
    MediaInsightsPipelineConfigurationElementKinesisDataStreamSinkConfiguration?
  >?
  kinesisDataStreamSinkConfiguration,

  /// Configuration for Lambda Function sink.
  final pulumi.Input<
    MediaInsightsPipelineConfigurationElementLambdaFunctionSinkConfiguration?
  >?
  lambdaFunctionSinkConfiguration,

  /// Configuration for S3 recording sink.
  final pulumi.Input<
    MediaInsightsPipelineConfigurationElementS3RecordingSinkConfiguration?
  >?
  s3RecordingSinkConfiguration,

  /// Configuration for SNS Topic sink.
  final pulumi.Input<
    MediaInsightsPipelineConfigurationElementSnsTopicSinkConfiguration?
  >?
  snsTopicSinkConfiguration,

  /// Configuration for SQS Queue sink.
  final pulumi.Input<
    MediaInsightsPipelineConfigurationElementSqsQueueSinkConfiguration?
  >?
  sqsQueueSinkConfiguration,

  /// Element type.
  required final pulumi.Input<String> type,

  /// Configuration for Voice analytics processor.
  final pulumi.Input<
    MediaInsightsPipelineConfigurationElementVoiceAnalyticsProcessorConfiguration?
  >?
  voiceAnalyticsProcessorConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amazonTranscribeCallAnalyticsProcessorConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MediaInsightsPipelineConfigurationElementAmazonTranscribeCallAnalyticsProcessorConfiguration,
            Map<String, dynamic>
          >(
            amazonTranscribeCallAnalyticsProcessorConfiguration,
            (value) => value.toMap(),
          ),
      'amazonTranscribeProcessorConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MediaInsightsPipelineConfigurationElementAmazonTranscribeProcessorConfiguration,
            Map<String, dynamic>
          >(amazonTranscribeProcessorConfiguration, (value) => value.toMap()),
      'kinesisDataStreamSinkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MediaInsightsPipelineConfigurationElementKinesisDataStreamSinkConfiguration,
            Map<String, dynamic>
          >(kinesisDataStreamSinkConfiguration, (value) => value.toMap()),
      'lambdaFunctionSinkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MediaInsightsPipelineConfigurationElementLambdaFunctionSinkConfiguration,
            Map<String, dynamic>
          >(lambdaFunctionSinkConfiguration, (value) => value.toMap()),
      's3RecordingSinkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MediaInsightsPipelineConfigurationElementS3RecordingSinkConfiguration,
            Map<String, dynamic>
          >(s3RecordingSinkConfiguration, (value) => value.toMap()),
      'snsTopicSinkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MediaInsightsPipelineConfigurationElementSnsTopicSinkConfiguration,
            Map<String, dynamic>
          >(snsTopicSinkConfiguration, (value) => value.toMap()),
      'sqsQueueSinkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MediaInsightsPipelineConfigurationElementSqsQueueSinkConfiguration,
            Map<String, dynamic>
          >(sqsQueueSinkConfiguration, (value) => value.toMap()),
      'type': type,
      'voiceAnalyticsProcessorConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MediaInsightsPipelineConfigurationElementVoiceAnalyticsProcessorConfiguration,
            Map<String, dynamic>
          >(voiceAnalyticsProcessorConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amazonTranscribeCallAnalyticsProcessorConfiguration: pulumi
          .decodeOptionalObjectInput(
            map['amazonTranscribeCallAnalyticsProcessorConfiguration'],
            MediaInsightsPipelineConfigurationElementAmazonTranscribeCallAnalyticsProcessorConfiguration
                .fromMap,
          ),
      amazonTranscribeProcessorConfiguration: pulumi.decodeOptionalObjectInput(
        map['amazonTranscribeProcessorConfiguration'],
        MediaInsightsPipelineConfigurationElementAmazonTranscribeProcessorConfiguration
            .fromMap,
      ),
      kinesisDataStreamSinkConfiguration: pulumi.decodeOptionalObjectInput(
        map['kinesisDataStreamSinkConfiguration'],
        MediaInsightsPipelineConfigurationElementKinesisDataStreamSinkConfiguration
            .fromMap,
      ),
      lambdaFunctionSinkConfiguration: pulumi.decodeOptionalObjectInput(
        map['lambdaFunctionSinkConfiguration'],
        MediaInsightsPipelineConfigurationElementLambdaFunctionSinkConfiguration
            .fromMap,
      ),
      s3RecordingSinkConfiguration: pulumi.decodeOptionalObjectInput(
        map['s3RecordingSinkConfiguration'],
        MediaInsightsPipelineConfigurationElementS3RecordingSinkConfiguration
            .fromMap,
      ),
      snsTopicSinkConfiguration: pulumi.decodeOptionalObjectInput(
        map['snsTopicSinkConfiguration'],
        MediaInsightsPipelineConfigurationElementSnsTopicSinkConfiguration
            .fromMap,
      ),
      sqsQueueSinkConfiguration: pulumi.decodeOptionalObjectInput(
        map['sqsQueueSinkConfiguration'],
        MediaInsightsPipelineConfigurationElementSqsQueueSinkConfiguration
            .fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      voiceAnalyticsProcessorConfiguration: pulumi.decodeOptionalObjectInput(
        map['voiceAnalyticsProcessorConfiguration'],
        MediaInsightsPipelineConfigurationElementVoiceAnalyticsProcessorConfiguration
            .fromMap,
      ),
    );
  }
}
