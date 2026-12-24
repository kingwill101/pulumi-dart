// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_application_configuration.dart';
import 'application_cloudwatch_logging_options.dart';

/// Input properties used for looking up and filtering Application resources.
class const ApplicationState({
  /// Application configuration. See `applicationConfiguration` Block below.
  final pulumi.Input<ApplicationApplicationConfiguration?>?
  applicationConfiguration,

  /// Application's mode. Valid values are `STREAMING`, `INTERACTIVE`.
  final pulumi.Input<String?>? applicationMode,

  /// ARN of the application.
  final pulumi.Input<String?>? arn,

  /// CloudWatch log stream to monitor application configuration errors. See `cloudwatchLoggingOptions` Block below.
  final pulumi.Input<ApplicationCloudwatchLoggingOptions?>?
  cloudwatchLoggingOptions,

  /// Current timestamp when the application was created.
  final pulumi.Input<String?>? createTimestamp,

  /// Summary description of the application.
  final pulumi.Input<String?>? description,

  /// Whether to force stop an unresponsive Flink-based application.
  final pulumi.Input<bool?>? forceStop,

  /// Current timestamp when the application was last updated.
  final pulumi.Input<String?>? lastUpdateTimestamp,

  /// Name of the application.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Runtime environment for the application. Valid values: `SQL-1_0`, `FLINK-1_6`, `FLINK-1_8`, `FLINK-1_11`, `FLINK-1_13`, `FLINK-1_15`, `FLINK-1_18`, `FLINK-1_19`, `FLINK-1_20`, `FLINK-2_2`, `FLINK-2_3`.
  final pulumi.Input<String?>? runtimeEnvironment,

  /// ARN of the IAM role used by the application to access Kinesis data streams, Kinesis Data Firehose delivery streams, Amazon S3 objects, and other external resources.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? serviceExecutionRole,

  /// Whether to start or stop the application.
  final pulumi.Input<bool?>? startApplication,

  /// Status of the application.
  final pulumi.Input<String?>? status,

  /// Map of tags to assign to the application. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Current application version. Kinesis Data Analytics updates the `versionId` each time the application is updated.
  final pulumi.Input<int?>? versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfiguration,
            Map<String, dynamic>
          >(applicationConfiguration, (value) => value.toMap()),
      'applicationMode': ?applicationMode,
      'arn': ?arn,
      'cloudwatchLoggingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationCloudwatchLoggingOptions,
            Map<String, dynamic>
          >(cloudwatchLoggingOptions, (value) => value.toMap()),
      'createTimestamp': ?createTimestamp,
      'description': ?description,
      'forceStop': ?forceStop,
      'lastUpdateTimestamp': ?lastUpdateTimestamp,
      'name': ?name,
      'region': ?region,
      'runtimeEnvironment': ?runtimeEnvironment,
      'serviceExecutionRole': ?serviceExecutionRole,
      'startApplication': ?startApplication,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'versionId': ?versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationConfiguration: pulumi.decodeOptionalObjectInput(
        map['applicationConfiguration'],
        ApplicationApplicationConfiguration.fromMap,
      ),
      applicationMode: pulumi.decodeOptionalInput(
        map['applicationMode'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      cloudwatchLoggingOptions: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLoggingOptions'],
        ApplicationCloudwatchLoggingOptions.fromMap,
      ),
      createTimestamp: pulumi.decodeOptionalInput(
        map['createTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      forceStop: pulumi.decodeOptionalInput(
        map['forceStop'],
        pulumi.decodeBool,
      ),
      lastUpdateTimestamp: pulumi.decodeOptionalInput(
        map['lastUpdateTimestamp'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      runtimeEnvironment: pulumi.decodeOptionalInput(
        map['runtimeEnvironment'],
        pulumi.decodeString,
      ),
      serviceExecutionRole: pulumi.decodeOptionalInput(
        map['serviceExecutionRole'],
        pulumi.decodeString,
      ),
      startApplication: pulumi.decodeOptionalInput(
        map['startApplication'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      versionId: pulumi.decodeOptionalInput(map['versionId'], pulumi.decodeInt),
    );
  }
}
