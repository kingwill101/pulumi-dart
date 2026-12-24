// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_metric_filter_metric_transformation.dart';

/// Input properties used for looking up and filtering LogMetricFilter resources.
class const LogMetricFilterState({
  /// Whether the metric filter will be applied on the transformed version of the log events instead of the original ingested log events. Defaults to `false`. Valid only for log groups that have an active log transformer.
  final pulumi.Input<bool?>? applyOnTransformedLogs,

  /// The name of the log group to associate the metric filter with.
  final pulumi.Input<String?>? logGroupName,

  /// A block defining collection of information needed to define how metric data gets emitted. See below.
  final pulumi.Input<LogMetricFilterMetricTransformation?>?
  metricTransformation,

  /// A name for the metric filter.
  final pulumi.Input<String?>? name,

  /// A valid [CloudWatch Logs filter pattern](https://docs.aws.amazon.com/AmazonCloudWatch/latest/DeveloperGuide/FilterAndPatternSyntax.html)
  /// for extracting metric data out of ingested log events.
  final pulumi.Input<String?>? pattern,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyOnTransformedLogs': ?applyOnTransformedLogs,
      'logGroupName': ?logGroupName,
      'metricTransformation':
          ?pulumi.Input.mapOptionalInputValue<
            LogMetricFilterMetricTransformation,
            Map<String, dynamic>
          >(metricTransformation, (value) => value.toMap()),
      'name': ?name,
      'pattern': ?pattern,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyOnTransformedLogs: pulumi.decodeOptionalInput(
        map['applyOnTransformedLogs'],
        pulumi.decodeBool,
      ),
      logGroupName: pulumi.decodeOptionalInput(
        map['logGroupName'],
        pulumi.decodeString,
      ),
      metricTransformation: pulumi.decodeOptionalObjectInput(
        map['metricTransformation'],
        LogMetricFilterMetricTransformation.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pattern: pulumi.decodeOptionalInput(map['pattern'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
