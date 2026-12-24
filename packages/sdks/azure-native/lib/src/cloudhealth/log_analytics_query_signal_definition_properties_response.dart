// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_rule_response.dart';

/// Log Analytics Query Signal Definition properties
class LogAnalyticsQuerySignalDefinitionPropertiesResponse {
  /// Unit of the signal result (e.g. Bytes, MilliSeconds, Percent, Count))
  final pulumi.Input<String?>? dataUnit;

  /// Date when the signal definition was (soft-)deleted
  final pulumi.Input<String> deletionDate;

  /// Display name
  final pulumi.Input<String?>? displayName;

  /// Evaluation rules for the signal definition
  final pulumi.Input<EvaluationRuleResponse> evaluationRules;

  /// Optional set of labels (key-value pairs)
  final pulumi.Input<Map<String, String>?>? labels;

  /// The status of the last operation.
  final pulumi.Input<String> provisioningState;

  /// Query text in KQL syntax
  final pulumi.Input<String> queryText;

  /// Interval in which the signal is being evaluated. Defaults to PT1M (1 minute).
  final pulumi.Input<String?>? refreshInterval;

  /// Supported signal kinds as discriminator
  /// Expected value is 'LogAnalyticsQuery'.
  final pulumi.Input<String> signalKind;

  /// Time range of signal. ISO duration format like PT10M. If not specified, the KQL query must define a time range.
  final pulumi.Input<String?>? timeGrain;

  /// Name of the column in the result set to evaluate against the thresholds. Defaults to the first column in the result set if not specified. The column must be numeric.
  final pulumi.Input<String?>? valueColumnName;

  /// Creates a new [LogAnalyticsQuerySignalDefinitionPropertiesResponse].
  /// [dataUnit] Unit of the signal result (e.g. Bytes, MilliSeconds, Percent, Count))
  /// [deletionDate] Date when the signal definition was (soft-)deleted
  /// [displayName] Display name
  /// [evaluationRules] Evaluation rules for the signal definition
  /// [labels] Optional set of labels (key-value pairs)
  /// [provisioningState] The status of the last operation.
  /// [queryText] Query text in KQL syntax
  /// [refreshInterval] Interval in which the signal is being evaluated. Defaults to PT1M (1 minute).
  /// [signalKind] Supported signal kinds as discriminator
  /// [timeGrain] Time range of signal. ISO duration format like PT10M. If not specified, the KQL query must define a time range.
  /// [valueColumnName] Name of the column in the result set to evaluate against the thresholds. Defaults to the first column in the result set if not specified. The column must be numeric.
  new({
    this.dataUnit,
    required this.deletionDate,
    this.displayName,
    required this.evaluationRules,
    this.labels,
    required this.provisioningState,
    required this.queryText,
    pulumi.Input<String?>? refreshInterval,
    required this.signalKind,
    this.timeGrain,
    this.valueColumnName,
  }) : refreshInterval = refreshInterval ?? pulumi.Input.fromValue('PT1M');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataUnit': ?dataUnit,
      'deletionDate': deletionDate,
      'displayName': ?displayName,
      'evaluationRules':
          pulumi.Input.mapInputValue<
            EvaluationRuleResponse,
            Map<String, dynamic>
          >(evaluationRules, (value) => value.toMap()),
      'labels': ?labels,
      'provisioningState': provisioningState,
      'queryText': queryText,
      'refreshInterval': ?refreshInterval,
      'signalKind': signalKind,
      'timeGrain': ?timeGrain,
      'valueColumnName': ?valueColumnName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataUnit: pulumi.decodeOptionalInput(
        map['dataUnit'],
        pulumi.decodeString,
      ),
      deletionDate: pulumi.decodeInput(
        map['deletionDate'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      evaluationRules: pulumi.decodeObjectInput(
        map['evaluationRules'],
        EvaluationRuleResponse.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      queryText: pulumi.decodeInput(map['queryText'], pulumi.decodeString),
      refreshInterval: pulumi.decodeOptionalInput(
        map['refreshInterval'],
        pulumi.decodeString,
      ),
      signalKind: pulumi.decodeInput(map['signalKind'], pulumi.decodeString),
      timeGrain: pulumi.decodeOptionalInput(
        map['timeGrain'],
        pulumi.decodeString,
      ),
      valueColumnName: pulumi.decodeOptionalInput(
        map['valueColumnName'],
        pulumi.decodeString,
      ),
    );
  }
}
