// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'observability_configuration_trace_configuration.dart';

/// {@template pulumi_apprunner_observability_configuration_observability_configuration_args_doc}
/// The set of arguments for ObservabilityConfiguration.
/// {@endtemplate}
/// {@macro pulumi_apprunner_observability_configuration_observability_configuration_args_doc}
class const ObservabilityConfigurationArgs({
  /// Name of the observability configuration.
  required final pulumi.Input<String> observabilityConfigurationName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Configuration of the tracing feature within this observability configuration. If you don't specify it, App Runner doesn't enable tracing. See `traceConfiguration` Block below for more details.
  final pulumi.Input<ObservabilityConfigurationTraceConfiguration?>?
  traceConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'observabilityConfigurationName': observabilityConfigurationName,
      'region': ?region,
      'tags': ?tags,
      'traceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ObservabilityConfigurationTraceConfiguration,
            Map<String, dynamic>
          >(traceConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      observabilityConfigurationName: pulumi.decodeInput(
        map['observabilityConfigurationName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      traceConfiguration: pulumi.decodeOptionalObjectInput(
        map['traceConfiguration'],
        ObservabilityConfigurationTraceConfiguration.fromMap,
      ),
    );
  }
}
