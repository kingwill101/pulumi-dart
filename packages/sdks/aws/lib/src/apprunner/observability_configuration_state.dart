// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'observability_configuration_trace_configuration.dart';

/// Input properties used for looking up and filtering ObservabilityConfiguration resources.
class const ObservabilityConfigurationState({
  /// ARN of this observability configuration.
  final pulumi.Input<String?>? arn,

  /// Whether the observability configuration has the highest `observabilityConfigurationRevision` among all configurations that share the same `observabilityConfigurationName`.
  final pulumi.Input<bool?>? latest,

  /// Name of the observability configuration.
  final pulumi.Input<String?>? observabilityConfigurationName,

  /// Revision of this observability configuration.
  final pulumi.Input<int?>? observabilityConfigurationRevision,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Current state of the observability configuration. An INACTIVE configuration revision has been deleted and can't be used. It is permanently removed some time after deletion.
  final pulumi.Input<String?>? status,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration of the tracing feature within this observability configuration. If you don't specify it, App Runner doesn't enable tracing. See `traceConfiguration` Block below for more details.
  final pulumi.Input<ObservabilityConfigurationTraceConfiguration?>?
  traceConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'latest': ?latest,
      'observabilityConfigurationName': ?observabilityConfigurationName,
      'observabilityConfigurationRevision': ?observabilityConfigurationRevision,
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'traceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ObservabilityConfigurationTraceConfiguration,
            Map<String, dynamic>
          >(traceConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      latest: pulumi.decodeOptionalInput(map['latest'], pulumi.decodeBool),
      observabilityConfigurationName: pulumi.decodeOptionalInput(
        map['observabilityConfigurationName'],
        pulumi.decodeString,
      ),
      observabilityConfigurationRevision: pulumi.decodeOptionalInput(
        map['observabilityConfigurationRevision'],
        pulumi.decodeInt,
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
      traceConfiguration: pulumi.decodeOptionalObjectInput(
        map['traceConfiguration'],
        ObservabilityConfigurationTraceConfiguration.fromMap,
      ),
    );
  }
}
