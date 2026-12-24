// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_application_cloudwatch_logging_options.dart';
import 'analytics_application_inputs.dart';
import 'analytics_application_output.dart';
import 'analytics_application_reference_data_sources.dart';

/// {@template pulumi_kinesis_analytics_application_analytics_application_args_doc}
/// The set of arguments for AnalyticsApplication.
/// {@endtemplate}
/// {@macro pulumi_kinesis_analytics_application_analytics_application_args_doc}
class const AnalyticsApplicationArgs({
  /// CloudWatch log stream options to monitor application errors. See `cloudwatchLoggingOptions` Block below for details.
  final pulumi.Input<AnalyticsApplicationCloudwatchLoggingOptions?>?
  cloudwatchLoggingOptions,

  /// SQL Code to transform input data, and generate output.
  final pulumi.Input<String?>? code,

  /// Description of the application.
  final pulumi.Input<String?>? description,

  /// Input configuration of the application. See `inputs` Block below for details.
  final pulumi.Input<AnalyticsApplicationInputs?>? inputs,

  /// Name of the Kinesis Analytics Application.
  final pulumi.Input<String?>? name,

  /// Output destination configuration of the application. See `outputs` Block below for details.
  final pulumi.Input<List<AnalyticsApplicationOutput>?>? outputs,

  /// S3 Reference Data Source for the application. See `referenceDataSources` Block below for details.
  final pulumi.Input<AnalyticsApplicationReferenceDataSources?>?
  referenceDataSources,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether to start or stop the Kinesis Analytics Application. To start an application, an input with a defined `startingPosition` must be configured. To modify an application's starting position, first stop the application by setting `startApplication = false`, then update `startingPosition` and set `startApplication = true`.
  final pulumi.Input<bool?>? startApplication,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLoggingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticsApplicationCloudwatchLoggingOptions,
            Map<String, dynamic>
          >(cloudwatchLoggingOptions, (value) => value.toMap()),
      'code': ?code,
      'description': ?description,
      'inputs':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticsApplicationInputs,
            Map<String, dynamic>
          >(inputs, (value) => value.toMap()),
      'name': ?name,
      'outputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AnalyticsApplicationOutput>,
            List<Map<String, dynamic>>
          >(
            outputs,
            (value) =>
                pulumi.Input.encodeList<
                  AnalyticsApplicationOutput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'referenceDataSources':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticsApplicationReferenceDataSources,
            Map<String, dynamic>
          >(referenceDataSources, (value) => value.toMap()),
      'region': ?region,
      'startApplication': ?startApplication,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLoggingOptions: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLoggingOptions'],
        AnalyticsApplicationCloudwatchLoggingOptions.fromMap,
      ),
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      inputs: pulumi.decodeOptionalObjectInput(
        map['inputs'],
        AnalyticsApplicationInputs.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputs: pulumi.decodeOptionalInput(
        map['outputs'],
        (value) =>
            pulumi.decodeObjectList(value, AnalyticsApplicationOutput.fromMap),
      ),
      referenceDataSources: pulumi.decodeOptionalObjectInput(
        map['referenceDataSources'],
        AnalyticsApplicationReferenceDataSources.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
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
