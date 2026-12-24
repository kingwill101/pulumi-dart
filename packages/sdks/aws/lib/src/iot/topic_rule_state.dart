// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'topic_rule_cloudwatch_alarm.dart';
import 'topic_rule_cloudwatch_log.dart';
import 'topic_rule_cloudwatch_metric.dart';
import 'topic_rule_dynamodb.dart';
import 'topic_rule_dynamodbv2.dart';
import 'topic_rule_elasticsearch.dart';
import 'topic_rule_error_action.dart';
import 'topic_rule_firehose.dart';
import 'topic_rule_http.dart';
import 'topic_rule_iot_analytic.dart';
import 'topic_rule_iot_event.dart';
import 'topic_rule_kafka.dart';
import 'topic_rule_kinesis.dart';
import 'topic_rule_lambda.dart';
import 'topic_rule_republish.dart';
import 'topic_rule_s3.dart';
import 'topic_rule_sns.dart';
import 'topic_rule_sqs.dart';
import 'topic_rule_step_function.dart';
import 'topic_rule_timestream.dart';

/// Input properties used for looking up and filtering TopicRule resources.
class const TopicRuleState({
  /// The ARN of the topic rule
  final pulumi.Input<String?>? arn,
  final pulumi.Input<List<TopicRuleCloudwatchAlarm>?>? cloudwatchAlarms,
  final pulumi.Input<List<TopicRuleCloudwatchLog>?>? cloudwatchLogs,
  final pulumi.Input<List<TopicRuleCloudwatchMetric>?>? cloudwatchMetrics,

  /// The description of the rule.
  final pulumi.Input<String?>? description,
  final pulumi.Input<List<TopicRuleDynamodb>?>? dynamodbs,
  final pulumi.Input<List<TopicRuleDynamodbv2>?>? dynamodbv2s,
  final pulumi.Input<List<TopicRuleElasticsearch>?>? elasticsearch,

  /// Specifies whether the rule is enabled.
  final pulumi.Input<bool?>? enabled,

  /// Configuration block with error action to be associated with the rule. See the documentation for `cloudwatchAlarm`, `cloudwatchLogs`, `cloudwatchMetric`, `dynamodb`, `dynamodbv2`, `elasticsearch`, `firehose`, `http`, `iotAnalytics`, `iotEvents`, `kafka`, `kinesis`, `lambda`, `republish`, `s3`, `sns`, `sqs`, `stepFunctions`, `timestream` configuration blocks for further configuration details.
  final pulumi.Input<TopicRuleErrorAction?>? errorAction,
  final pulumi.Input<List<TopicRuleFirehose>?>? firehoses,
  final pulumi.Input<List<TopicRuleHttp>?>? https,
  final pulumi.Input<List<TopicRuleIotAnalytic>?>? iotAnalytics,
  final pulumi.Input<List<TopicRuleIotEvent>?>? iotEvents,
  final pulumi.Input<List<TopicRuleKafka>?>? kafkas,
  final pulumi.Input<List<TopicRuleKinesis>?>? kineses,
  final pulumi.Input<List<TopicRuleLambda>?>? lambdas,

  /// The name of the rule.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<List<TopicRuleRepublish>?>? republishes,
  final pulumi.Input<List<TopicRuleS3>?>? s3,
  final pulumi.Input<List<TopicRuleSns>?>? sns,

  /// The SQL statement used to query the topic. For more information, see AWS IoT SQL Reference (http://docs.aws.amazon.com/iot/latest/developerguide/iot-rules.html#aws-iot-sql-reference) in the AWS IoT Developer Guide.
  final pulumi.Input<String?>? sql,

  /// The version of the SQL rules engine to use when evaluating the rule.
  final pulumi.Input<String?>? sqlVersion,
  final pulumi.Input<List<TopicRuleSqs>?>? sqs,
  final pulumi.Input<List<TopicRuleStepFunction>?>? stepFunctions,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<List<TopicRuleTimestream>?>? timestreams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cloudwatchAlarms':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleCloudwatchAlarm>,
            List<Map<String, dynamic>>
          >(
            cloudwatchAlarms,
            (value) =>
                pulumi.Input.encodeList<
                  TopicRuleCloudwatchAlarm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cloudwatchLogs':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleCloudwatchLog>,
            List<Map<String, dynamic>>
          >(
            cloudwatchLogs,
            (value) =>
                pulumi.Input.encodeList<
                  TopicRuleCloudwatchLog,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cloudwatchMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleCloudwatchMetric>,
            List<Map<String, dynamic>>
          >(
            cloudwatchMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  TopicRuleCloudwatchMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'dynamodbs':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleDynamodb>,
            List<Map<String, dynamic>>
          >(
            dynamodbs,
            (value) =>
                pulumi.Input.encodeList<
                  TopicRuleDynamodb,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dynamodbv2s':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleDynamodbv2>,
            List<Map<String, dynamic>>
          >(
            dynamodbv2s,
            (value) =>
                pulumi.Input.encodeList<
                  TopicRuleDynamodbv2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'elasticsearch':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleElasticsearch>,
            List<Map<String, dynamic>>
          >(
            elasticsearch,
            (value) =>
                pulumi.Input.encodeList<
                  TopicRuleElasticsearch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': ?enabled,
      'errorAction':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleErrorAction,
            Map<String, dynamic>
          >(errorAction, (value) => value.toMap()),
      'firehoses':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleFirehose>,
            List<Map<String, dynamic>>
          >(
            firehoses,
            (value) =>
                pulumi.Input.encodeList<
                  TopicRuleFirehose,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'https':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleHttp>,
            List<Map<String, dynamic>>
          >(
            https,
            (value) =>
                pulumi.Input.encodeList<TopicRuleHttp, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'iotAnalytics':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleIotAnalytic>,
            List<Map<String, dynamic>>
          >(
            iotAnalytics,
            (value) =>
                pulumi.Input.encodeList<
                  TopicRuleIotAnalytic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'iotEvents':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleIotEvent>,
            List<Map<String, dynamic>>
          >(
            iotEvents,
            (value) =>
                pulumi.Input.encodeList<
                  TopicRuleIotEvent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kafkas':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleKafka>,
            List<Map<String, dynamic>>
          >(
            kafkas,
            (value) =>
                pulumi.Input.encodeList<TopicRuleKafka, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'kineses':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleKinesis>,
            List<Map<String, dynamic>>
          >(
            kineses,
            (value) =>
                pulumi.Input.encodeList<TopicRuleKinesis, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'lambdas':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleLambda>,
            List<Map<String, dynamic>>
          >(
            lambdas,
            (value) =>
                pulumi.Input.encodeList<TopicRuleLambda, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': ?name,
      'region': ?region,
      'republishes':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleRepublish>,
            List<Map<String, dynamic>>
          >(
            republishes,
            (value) =>
                pulumi.Input.encodeList<
                  TopicRuleRepublish,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleS3>,
            List<Map<String, dynamic>>
          >(
            s3,
            (value) =>
                pulumi.Input.encodeList<TopicRuleS3, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sns':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleSns>,
            List<Map<String, dynamic>>
          >(
            sns,
            (value) =>
                pulumi.Input.encodeList<TopicRuleSns, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sql': ?sql,
      'sqlVersion': ?sqlVersion,
      'sqs':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleSqs>,
            List<Map<String, dynamic>>
          >(
            sqs,
            (value) =>
                pulumi.Input.encodeList<TopicRuleSqs, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'stepFunctions':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleStepFunction>,
            List<Map<String, dynamic>>
          >(
            stepFunctions,
            (value) =>
                pulumi.Input.encodeList<
                  TopicRuleStepFunction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timestreams':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleTimestream>,
            List<Map<String, dynamic>>
          >(
            timestreams,
            (value) =>
                pulumi.Input.encodeList<
                  TopicRuleTimestream,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      cloudwatchAlarms: pulumi.decodeOptionalInput(
        map['cloudwatchAlarms'],
        (value) =>
            pulumi.decodeObjectList(value, TopicRuleCloudwatchAlarm.fromMap),
      ),
      cloudwatchLogs: pulumi.decodeOptionalInput(
        map['cloudwatchLogs'],
        (value) =>
            pulumi.decodeObjectList(value, TopicRuleCloudwatchLog.fromMap),
      ),
      cloudwatchMetrics: pulumi.decodeOptionalInput(
        map['cloudwatchMetrics'],
        (value) =>
            pulumi.decodeObjectList(value, TopicRuleCloudwatchMetric.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dynamodbs: pulumi.decodeOptionalInput(
        map['dynamodbs'],
        (value) => pulumi.decodeObjectList(value, TopicRuleDynamodb.fromMap),
      ),
      dynamodbv2s: pulumi.decodeOptionalInput(
        map['dynamodbv2s'],
        (value) => pulumi.decodeObjectList(value, TopicRuleDynamodbv2.fromMap),
      ),
      elasticsearch: pulumi.decodeOptionalInput(
        map['elasticsearch'],
        (value) =>
            pulumi.decodeObjectList(value, TopicRuleElasticsearch.fromMap),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      errorAction: pulumi.decodeOptionalObjectInput(
        map['errorAction'],
        TopicRuleErrorAction.fromMap,
      ),
      firehoses: pulumi.decodeOptionalInput(
        map['firehoses'],
        (value) => pulumi.decodeObjectList(value, TopicRuleFirehose.fromMap),
      ),
      https: pulumi.decodeOptionalInput(
        map['https'],
        (value) => pulumi.decodeObjectList(value, TopicRuleHttp.fromMap),
      ),
      iotAnalytics: pulumi.decodeOptionalInput(
        map['iotAnalytics'],
        (value) => pulumi.decodeObjectList(value, TopicRuleIotAnalytic.fromMap),
      ),
      iotEvents: pulumi.decodeOptionalInput(
        map['iotEvents'],
        (value) => pulumi.decodeObjectList(value, TopicRuleIotEvent.fromMap),
      ),
      kafkas: pulumi.decodeOptionalInput(
        map['kafkas'],
        (value) => pulumi.decodeObjectList(value, TopicRuleKafka.fromMap),
      ),
      kineses: pulumi.decodeOptionalInput(
        map['kineses'],
        (value) => pulumi.decodeObjectList(value, TopicRuleKinesis.fromMap),
      ),
      lambdas: pulumi.decodeOptionalInput(
        map['lambdas'],
        (value) => pulumi.decodeObjectList(value, TopicRuleLambda.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      republishes: pulumi.decodeOptionalInput(
        map['republishes'],
        (value) => pulumi.decodeObjectList(value, TopicRuleRepublish.fromMap),
      ),
      s3: pulumi.decodeOptionalInput(
        map['s3'],
        (value) => pulumi.decodeObjectList(value, TopicRuleS3.fromMap),
      ),
      sns: pulumi.decodeOptionalInput(
        map['sns'],
        (value) => pulumi.decodeObjectList(value, TopicRuleSns.fromMap),
      ),
      sql: pulumi.decodeOptionalInput(map['sql'], pulumi.decodeString),
      sqlVersion: pulumi.decodeOptionalInput(
        map['sqlVersion'],
        pulumi.decodeString,
      ),
      sqs: pulumi.decodeOptionalInput(
        map['sqs'],
        (value) => pulumi.decodeObjectList(value, TopicRuleSqs.fromMap),
      ),
      stepFunctions: pulumi.decodeOptionalInput(
        map['stepFunctions'],
        (value) =>
            pulumi.decodeObjectList(value, TopicRuleStepFunction.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timestreams: pulumi.decodeOptionalInput(
        map['timestreams'],
        (value) => pulumi.decodeObjectList(value, TopicRuleTimestream.fromMap),
      ),
    );
  }
}
