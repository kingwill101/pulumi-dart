// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prediction_grades.dart';
import 'prediction_mappings.dart';

/// {@template pulumi_customerinsights_prediction_args_doc}
/// The set of arguments for Prediction.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_prediction_args_doc}
class const PredictionArgs({
  /// Whether do auto analyze.
  required final pulumi.Input<bool> autoAnalyze,

  /// Description of the prediction.
  final pulumi.Input<Map<String, String>?>? description,

  /// Display name of the prediction.
  final pulumi.Input<Map<String, String>?>? displayName,

  /// The prediction grades.
  final pulumi.Input<List<PredictionGrades>?>? grades,

  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// Interaction types involved in the prediction.
  final pulumi.Input<List<String>?>? involvedInteractionTypes,

  /// KPI types involved in the prediction.
  final pulumi.Input<List<String>?>? involvedKpiTypes,

  /// Relationships involved in the prediction.
  final pulumi.Input<List<String>?>? involvedRelationships,

  /// Definition of the link mapping of prediction.
  required final pulumi.Input<PredictionMappings> mappings,

  /// Negative outcome expression.
  required final pulumi.Input<String> negativeOutcomeExpression,

  /// Positive outcome expression.
  required final pulumi.Input<String> positiveOutcomeExpression,

  /// Name of the prediction.
  final pulumi.Input<String?>? predictionName,

  /// Primary profile type.
  required final pulumi.Input<String> primaryProfileType,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Scope expression.
  required final pulumi.Input<String> scopeExpression,

  /// Score label.
  required final pulumi.Input<String> scoreLabel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoAnalyze': autoAnalyze,
      'description': ?description,
      'displayName': ?displayName,
      'grades':
          ?pulumi.Input.mapOptionalInputValue<
            List<PredictionGrades>,
            List<Map<String, dynamic>>
          >(
            grades,
            (value) =>
                pulumi.Input.encodeList<PredictionGrades, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'hubName': hubName,
      'involvedInteractionTypes': ?involvedInteractionTypes,
      'involvedKpiTypes': ?involvedKpiTypes,
      'involvedRelationships': ?involvedRelationships,
      'mappings':
          pulumi.Input.mapInputValue<PredictionMappings, Map<String, dynamic>>(
            mappings,
            (value) => value.toMap(),
          ),
      'negativeOutcomeExpression': negativeOutcomeExpression,
      'positiveOutcomeExpression': positiveOutcomeExpression,
      'predictionName': ?predictionName,
      'primaryProfileType': primaryProfileType,
      'resourceGroupName': resourceGroupName,
      'scopeExpression': scopeExpression,
      'scoreLabel': scoreLabel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoAnalyze: pulumi.decodeInput(map['autoAnalyze'], pulumi.decodeBool),
      description: pulumi.decodeOptionalInput(
        map['description'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      grades: pulumi.decodeOptionalInput(
        map['grades'],
        (value) => pulumi.decodeObjectList(value, PredictionGrades.fromMap),
      ),
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      involvedInteractionTypes: pulumi.decodeOptionalInput(
        map['involvedInteractionTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      involvedKpiTypes: pulumi.decodeOptionalInput(
        map['involvedKpiTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      involvedRelationships: pulumi.decodeOptionalInput(
        map['involvedRelationships'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mappings: pulumi.decodeObjectInput(
        map['mappings'],
        PredictionMappings.fromMap,
      ),
      negativeOutcomeExpression: pulumi.decodeInput(
        map['negativeOutcomeExpression'],
        pulumi.decodeString,
      ),
      positiveOutcomeExpression: pulumi.decodeInput(
        map['positiveOutcomeExpression'],
        pulumi.decodeString,
      ),
      predictionName: pulumi.decodeOptionalInput(
        map['predictionName'],
        pulumi.decodeString,
      ),
      primaryProfileType: pulumi.decodeInput(
        map['primaryProfileType'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scopeExpression: pulumi.decodeInput(
        map['scopeExpression'],
        pulumi.decodeString,
      ),
      scoreLabel: pulumi.decodeInput(map['scoreLabel'], pulumi.decodeString),
    );
  }
}
