// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_transformation.dart';

/// Definition of awsLogsMetricFilter
class const AwsLogsMetricFilterProperties({
  /// The name of the metric filter.
  final pulumi.Input<String?>? filterName,

  /// A filter pattern for extracting metric data out of ingested log events. For more information, see [Filter and Pattern Syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/FilterAndPatternSyntax.html).
  final pulumi.Input<String?>? filterPattern,

  /// The name of an existing log group that you want to associate with this metric filter.
  final pulumi.Input<String?>? logGroupName,

  /// The metric transformations.
  final pulumi.Input<List<MetricTransformation>?>? metricTransformations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filterName': ?filterName,
      'filterPattern': ?filterPattern,
      'logGroupName': ?logGroupName,
      'metricTransformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetricTransformation>,
            List<Map<String, dynamic>>
          >(
            metricTransformations,
            (value) =>
                pulumi.Input.encodeList<
                  MetricTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterName: pulumi.decodeOptionalInput(
        map['filterName'],
        pulumi.decodeString,
      ),
      filterPattern: pulumi.decodeOptionalInput(
        map['filterPattern'],
        pulumi.decodeString,
      ),
      logGroupName: pulumi.decodeOptionalInput(
        map['logGroupName'],
        pulumi.decodeString,
      ),
      metricTransformations: pulumi.decodeOptionalInput(
        map['metricTransformations'],
        (value) => pulumi.decodeObjectList(value, MetricTransformation.fromMap),
      ),
    );
  }
}
