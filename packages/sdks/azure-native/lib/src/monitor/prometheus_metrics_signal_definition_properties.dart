// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_rule.dart';

/// Prometheus Metrics Signal Definition properties
class PrometheusMetricsSignalDefinitionProperties {
  /// Unit of the signal result (e.g. Bytes, MilliSeconds, Percent, Count))
  final pulumi.Input<String?>? dataUnit;

  /// Display name
  final pulumi.Input<String?>? displayName;

  /// Evaluation rules for the signal definition
  final pulumi.Input<EvaluationRule> evaluationRules;

  /// Query text in PromQL syntax
  final pulumi.Input<String> queryText;

  /// Interval in which the signal is being evaluated. Defaults to PT1M (1 minute).
  final pulumi.Input<dynamic>? refreshInterval;

  /// Supported signal kinds as discriminator
  /// Expected value is 'PrometheusMetricsQuery'.
  final pulumi.Input<String> signalKind;

  /// Optional set of labels (key-value pairs)
  final pulumi.Input<Map<String, String>?>? tags;

  /// Time range of signal. ISO duration format like PT10M.
  final pulumi.Input<String?>? timeGrain;

  /// Creates a new [PrometheusMetricsSignalDefinitionProperties].
  /// [dataUnit] Unit of the signal result (e.g. Bytes, MilliSeconds, Percent, Count))
  /// [displayName] Display name
  /// [evaluationRules] Evaluation rules for the signal definition
  /// [queryText] Query text in PromQL syntax
  /// [refreshInterval] Interval in which the signal is being evaluated. Defaults to PT1M (1 minute).
  /// [signalKind] Supported signal kinds as discriminator
  /// [tags] Optional set of labels (key-value pairs)
  /// [timeGrain] Time range of signal. ISO duration format like PT10M.
  new({
    this.dataUnit,
    this.displayName,
    required this.evaluationRules,
    required this.queryText,
    pulumi.Input<dynamic>? refreshInterval,
    required this.signalKind,
    this.tags,
    this.timeGrain,
  }) : refreshInterval = refreshInterval ?? pulumi.Input.fromValue('PT1M');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataUnit': ?dataUnit,
      'displayName': ?displayName,
      'evaluationRules':
          pulumi.Input.mapInputValue<EvaluationRule, Map<String, dynamic>>(
            evaluationRules,
            (value) => value.toMap(),
          ),
      'queryText': queryText,
      'refreshInterval': ?refreshInterval,
      'signalKind': signalKind,
      'tags': ?tags,
      'timeGrain': ?timeGrain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataUnit: pulumi.decodeOptionalInput(
        map['dataUnit'],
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
      queryText: pulumi.decodeInput(map['queryText'], pulumi.decodeString),
      refreshInterval: pulumi.decodeOptionalInput(
        map['refreshInterval'],
        (value) => value,
      ),
      signalKind: pulumi.decodeInput(map['signalKind'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeGrain: pulumi.decodeOptionalInput(
        map['timeGrain'],
        pulumi.decodeString,
      ),
    );
  }
}
