// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_application_configuration.dart';
import 'application_cloudwatch_logging_options.dart';

/// {@template pulumi_kinesisanalyticsv2_application_application_args_doc}
/// The set of arguments for Application.
/// {@endtemplate}
/// {@macro pulumi_kinesisanalyticsv2_application_application_args_doc}
class const ApplicationArgs({
  /// Application configuration. See `applicationConfiguration` Block below.
  final pulumi.Input<ApplicationApplicationConfiguration?>?
  applicationConfiguration,

  /// Application's mode. Valid values are `STREAMING`, `INTERACTIVE`.
  final pulumi.Input<String?>? applicationMode,

  /// CloudWatch log stream to monitor application configuration errors. See `cloudwatchLoggingOptions` Block below.
  final pulumi.Input<ApplicationCloudwatchLoggingOptions?>?
  cloudwatchLoggingOptions,

  /// Summary description of the application.
  final pulumi.Input<String?>? description,

  /// Whether to force stop an unresponsive Flink-based application.
  final pulumi.Input<bool?>? forceStop,

  /// Name of the application.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Runtime environment for the application. Valid values: `SQL-1_0`, `FLINK-1_6`, `FLINK-1_8`, `FLINK-1_11`, `FLINK-1_13`, `FLINK-1_15`, `FLINK-1_18`, `FLINK-1_19`, `FLINK-1_20`, `FLINK-2_2`, `FLINK-2_3`.
  required final pulumi.Input<String> runtimeEnvironment,

  /// ARN of the IAM role used by the application to access Kinesis data streams, Kinesis Data Firehose delivery streams, Amazon S3 objects, and other external resources.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> serviceExecutionRole,

  /// Whether to start or stop the application.
  final pulumi.Input<bool?>? startApplication,

  /// Map of tags to assign to the application. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfiguration,
            Map<String, dynamic>
          >(applicationConfiguration, (value) => value.toMap()),
      'applicationMode': ?applicationMode,
      'cloudwatchLoggingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationCloudwatchLoggingOptions,
            Map<String, dynamic>
          >(cloudwatchLoggingOptions, (value) => value.toMap()),
      'description': ?description,
      'forceStop': ?forceStop,
      'name': ?name,
      'region': ?region,
      'runtimeEnvironment': runtimeEnvironment,
      'serviceExecutionRole': serviceExecutionRole,
      'startApplication': ?startApplication,
      'tags': ?tags,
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
      cloudwatchLoggingOptions: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLoggingOptions'],
        ApplicationCloudwatchLoggingOptions.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      forceStop: pulumi.decodeOptionalInput(
        map['forceStop'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      runtimeEnvironment: pulumi.decodeInput(
        map['runtimeEnvironment'],
        pulumi.decodeString,
      ),
      serviceExecutionRole: pulumi.decodeInput(
        map['serviceExecutionRole'],
        pulumi.decodeString,
      ),
      startApplication: pulumi.decodeOptionalInput(
        map['startApplication'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
