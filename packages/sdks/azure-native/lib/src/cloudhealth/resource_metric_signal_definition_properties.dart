// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_rule.dart';

/// Azure Resource Metric Signal Definition properties
class ResourceMetricSignalDefinitionProperties {
  /// Type of aggregation to apply to the metric
  final pulumi.Input<dynamic> aggregationType;

  /// Unit of the signal result (e.g. Bytes, MilliSeconds, Percent, Count))
  final pulumi.Input<String?>? dataUnit;

  /// Optional: Dimension to split by
  final pulumi.Input<String?>? dimension;

  /// Optional: Dimension filter to apply to the dimension. Must only be set if also Dimension is set.
  final pulumi.Input<String?>? dimensionFilter;

  /// Display name
  final pulumi.Input<String?>? displayName;

  /// Evaluation rules for the signal definition
  final pulumi.Input<EvaluationRule> evaluationRules;

  /// Optional set of labels (key-value pairs)
  final pulumi.Input<Map<String, String>?>? labels;

  /// Name of the metric
  final pulumi.Input<String> metricName;

  /// Metric namespace
  final pulumi.Input<String> metricNamespace;

  /// Interval in which the signal is being evaluated. Defaults to PT1M (1 minute).
  final pulumi.Input<dynamic>? refreshInterval;

  /// Supported signal kinds as discriminator
  /// Expected value is 'AzureResourceMetric'.
  final pulumi.Input<String> signalKind;

  /// Time range of signal. ISO duration format like PT10M.
  final pulumi.Input<String> timeGrain;

  /// Creates a new [ResourceMetricSignalDefinitionProperties].
  /// [aggregationType] Type of aggregation to apply to the metric
  /// [dataUnit] Unit of the signal result (e.g. Bytes, MilliSeconds, Percent, Count))
  /// [dimension] Optional: Dimension to split by
  /// [dimensionFilter] Optional: Dimension filter to apply to the dimension. Must only be set if also Dimension is set.
  /// [displayName] Display name
  /// [evaluationRules] Evaluation rules for the signal definition
  /// [labels] Optional set of labels (key-value pairs)
  /// [metricName] Name of the metric
  /// [metricNamespace] Metric namespace
  /// [refreshInterval] Interval in which the signal is being evaluated. Defaults to PT1M (1 minute).
  /// [signalKind] Supported signal kinds as discriminator
  /// [timeGrain] Time range of signal. ISO duration format like PT10M.
  new({
    required this.aggregationType,
    this.dataUnit,
    this.dimension,
    this.dimensionFilter,
    this.displayName,
    required this.evaluationRules,
    this.labels,
    required this.metricName,
    required this.metricNamespace,
    pulumi.Input<dynamic>? refreshInterval,
    required this.signalKind,
    required this.timeGrain,
  }) : refreshInterval = refreshInterval ?? pulumi.Input.fromValue('PT1M');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationType': aggregationType,
      'dataUnit': ?dataUnit,
      'dimension': ?dimension,
      'dimensionFilter': ?dimensionFilter,
      'displayName': ?displayName,
      'evaluationRules':
          pulumi.Input.mapInputValue<EvaluationRule, Map<String, dynamic>>(
            evaluationRules,
            (value) => value.toMap(),
          ),
      'labels': ?labels,
      'metricName': metricName,
      'metricNamespace': metricNamespace,
      'refreshInterval': ?refreshInterval,
      'signalKind': signalKind,
      'timeGrain': timeGrain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationType: pulumi.decodeInput(
        map['aggregationType'],
        (value) => value,
      ),
      dataUnit: pulumi.decodeOptionalInput(
        map['dataUnit'],
        pulumi.decodeString,
      ),
      dimension: pulumi.decodeOptionalInput(
        map['dimension'],
        pulumi.decodeString,
      ),
      dimensionFilter: pulumi.decodeOptionalInput(
        map['dimensionFilter'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      evaluationRules: pulumi.decodeObjectInput(
        map['evaluationRules'],
        EvaluationRule.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      metricNamespace: pulumi.decodeInput(
        map['metricNamespace'],
        pulumi.decodeString,
      ),
      refreshInterval: pulumi.decodeOptionalInput(
        map['refreshInterval'],
        (value) => value,
      ),
      signalKind: pulumi.decodeInput(map['signalKind'], pulumi.decodeString),
      timeGrain: pulumi.decodeInput(map['timeGrain'], pulumi.decodeString),
    );
  }
}
