// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'topic_rule_error_action_cloudwatch_alarm.dart';
import 'topic_rule_error_action_cloudwatch_logs.dart';
import 'topic_rule_error_action_cloudwatch_metric.dart';
import 'topic_rule_error_action_dynamodb.dart';
import 'topic_rule_error_action_dynamodbv2.dart';
import 'topic_rule_error_action_elasticsearch.dart';
import 'topic_rule_error_action_firehose.dart';
import 'topic_rule_error_action_http.dart';
import 'topic_rule_error_action_iot_analytics.dart';
import 'topic_rule_error_action_iot_events.dart';
import 'topic_rule_error_action_kafka.dart';
import 'topic_rule_error_action_kinesis.dart';
import 'topic_rule_error_action_lambda.dart';
import 'topic_rule_error_action_republish.dart';
import 'topic_rule_error_action_s3.dart';
import 'topic_rule_error_action_sns.dart';
import 'topic_rule_error_action_sqs.dart';
import 'topic_rule_error_action_step_functions.dart';
import 'topic_rule_error_action_timestream.dart';

class const TopicRuleErrorAction({
  final pulumi.Input<TopicRuleErrorActionCloudwatchAlarm?>? cloudwatchAlarm,
  final pulumi.Input<TopicRuleErrorActionCloudwatchLogs?>? cloudwatchLogs,
  final pulumi.Input<TopicRuleErrorActionCloudwatchMetric?>? cloudwatchMetric,
  final pulumi.Input<TopicRuleErrorActionDynamodb?>? dynamodb,
  final pulumi.Input<TopicRuleErrorActionDynamodbv2?>? dynamodbv2,
  final pulumi.Input<TopicRuleErrorActionElasticsearch?>? elasticsearch,
  final pulumi.Input<TopicRuleErrorActionFirehose?>? firehose,
  final pulumi.Input<TopicRuleErrorActionHttp?>? http,
  final pulumi.Input<TopicRuleErrorActionIotAnalytics?>? iotAnalytics,
  final pulumi.Input<TopicRuleErrorActionIotEvents?>? iotEvents,
  final pulumi.Input<TopicRuleErrorActionKafka?>? kafka,
  final pulumi.Input<TopicRuleErrorActionKinesis?>? kinesis,
  final pulumi.Input<TopicRuleErrorActionLambda?>? lambda,
  final pulumi.Input<TopicRuleErrorActionRepublish?>? republish,
  final pulumi.Input<TopicRuleErrorActionS3?>? s3,
  final pulumi.Input<TopicRuleErrorActionSns?>? sns,
  final pulumi.Input<TopicRuleErrorActionSqs?>? sqs,
  final pulumi.Input<TopicRuleErrorActionStepFunctions?>? stepFunctions,
  final pulumi.Input<TopicRuleErrorActionTimestream?>? timestream,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchAlarm':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionCloudwatchAlarm,
            Map<String, dynamic>
          >(cloudwatchAlarm, (value) => value.toMap()),
      'cloudwatchLogs':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionCloudwatchLogs,
            Map<String, dynamic>
          >(cloudwatchLogs, (value) => value.toMap()),
      'cloudwatchMetric':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionCloudwatchMetric,
            Map<String, dynamic>
          >(cloudwatchMetric, (value) => value.toMap()),
      'dynamodb':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionDynamodb,
            Map<String, dynamic>
          >(dynamodb, (value) => value.toMap()),
      'dynamodbv2':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionDynamodbv2,
            Map<String, dynamic>
          >(dynamodbv2, (value) => value.toMap()),
      'elasticsearch':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionElasticsearch,
            Map<String, dynamic>
          >(elasticsearch, (value) => value.toMap()),
      'firehose':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionFirehose,
            Map<String, dynamic>
          >(firehose, (value) => value.toMap()),
      'http':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionHttp,
            Map<String, dynamic>
          >(http, (value) => value.toMap()),
      'iotAnalytics':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionIotAnalytics,
            Map<String, dynamic>
          >(iotAnalytics, (value) => value.toMap()),
      'iotEvents':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionIotEvents,
            Map<String, dynamic>
          >(iotEvents, (value) => value.toMap()),
      'kafka':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionKafka,
            Map<String, dynamic>
          >(kafka, (value) => value.toMap()),
      'kinesis':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionKinesis,
            Map<String, dynamic>
          >(kinesis, (value) => value.toMap()),
      'lambda':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionLambda,
            Map<String, dynamic>
          >(lambda, (value) => value.toMap()),
      'republish':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionRepublish,
            Map<String, dynamic>
          >(republish, (value) => value.toMap()),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
      'sns':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionSns,
            Map<String, dynamic>
          >(sns, (value) => value.toMap()),
      'sqs':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionSqs,
            Map<String, dynamic>
          >(sqs, (value) => value.toMap()),
      'stepFunctions':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionStepFunctions,
            Map<String, dynamic>
          >(stepFunctions, (value) => value.toMap()),
      'timestream':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorActionTimestream,
            Map<String, dynamic>
          >(timestream, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchAlarm: pulumi.decodeOptionalObjectInput(
        map['cloudwatchAlarm'],
        TopicRuleErrorActionCloudwatchAlarm.fromMap,
      ),
      cloudwatchLogs: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLogs'],
        TopicRuleErrorActionCloudwatchLogs.fromMap,
      ),
      cloudwatchMetric: pulumi.decodeOptionalObjectInput(
        map['cloudwatchMetric'],
        TopicRuleErrorActionCloudwatchMetric.fromMap,
      ),
      dynamodb: pulumi.decodeOptionalObjectInput(
        map['dynamodb'],
        TopicRuleErrorActionDynamodb.fromMap,
      ),
      dynamodbv2: pulumi.decodeOptionalObjectInput(
        map['dynamodbv2'],
        TopicRuleErrorActionDynamodbv2.fromMap,
      ),
      elasticsearch: pulumi.decodeOptionalObjectInput(
        map['elasticsearch'],
        TopicRuleErrorActionElasticsearch.fromMap,
      ),
      firehose: pulumi.decodeOptionalObjectInput(
        map['firehose'],
        TopicRuleErrorActionFirehose.fromMap,
      ),
      http: pulumi.decodeOptionalObjectInput(
        map['http'],
        TopicRuleErrorActionHttp.fromMap,
      ),
      iotAnalytics: pulumi.decodeOptionalObjectInput(
        map['iotAnalytics'],
        TopicRuleErrorActionIotAnalytics.fromMap,
      ),
      iotEvents: pulumi.decodeOptionalObjectInput(
        map['iotEvents'],
        TopicRuleErrorActionIotEvents.fromMap,
      ),
      kafka: pulumi.decodeOptionalObjectInput(
        map['kafka'],
        TopicRuleErrorActionKafka.fromMap,
      ),
      kinesis: pulumi.decodeOptionalObjectInput(
        map['kinesis'],
        TopicRuleErrorActionKinesis.fromMap,
      ),
      lambda: pulumi.decodeOptionalObjectInput(
        map['lambda'],
        TopicRuleErrorActionLambda.fromMap,
      ),
      republish: pulumi.decodeOptionalObjectInput(
        map['republish'],
        TopicRuleErrorActionRepublish.fromMap,
      ),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        TopicRuleErrorActionS3.fromMap,
      ),
      sns: pulumi.decodeOptionalObjectInput(
        map['sns'],
        TopicRuleErrorActionSns.fromMap,
      ),
      sqs: pulumi.decodeOptionalObjectInput(
        map['sqs'],
        TopicRuleErrorActionSqs.fromMap,
      ),
      stepFunctions: pulumi.decodeOptionalObjectInput(
        map['stepFunctions'],
        TopicRuleErrorActionStepFunctions.fromMap,
      ),
      timestream: pulumi.decodeOptionalObjectInput(
        map['timestream'],
        TopicRuleErrorActionTimestream.fromMap,
      ),
    );
  }
}
