// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prediction_response_grades.dart';
import 'prediction_response_mappings.dart';
import 'prediction_response_system_generated_entities.dart';

/// Result data returned by getPrediction.
class const GetPredictionResult({
  /// Whether do auto analyze.
  final bool? autoAnalyze,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Description of the prediction.
  final Map<String, String>? description,

  /// Display name of the prediction.
  final Map<String, String>? displayName,

  /// The prediction grades.
  final List<PredictionResponseGrades>? grades,

  /// Resource ID.
  final String? id,

  /// Interaction types involved in the prediction.
  final List<String>? involvedInteractionTypes,

  /// KPI types involved in the prediction.
  final List<String>? involvedKpiTypes,

  /// Relationships involved in the prediction.
  final List<String>? involvedRelationships,

  /// Definition of the link mapping of prediction.
  final PredictionResponseMappings? mappings,

  /// Resource name.
  final String? name,

  /// Negative outcome expression.
  final String? negativeOutcomeExpression,

  /// Positive outcome expression.
  final String? positiveOutcomeExpression,

  /// Name of the prediction.
  final String? predictionName,

  /// Primary profile type.
  final String? primaryProfileType,

  /// Provisioning state.
  final String? provisioningState,

  /// Scope expression.
  final String? scopeExpression,

  /// Score label.
  final String? scoreLabel,

  /// System generated entities.
  final PredictionResponseSystemGeneratedEntities? systemGeneratedEntities,

  /// The hub name.
  final String? tenantId,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoAnalyze': ?autoAnalyze,
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'grades': ?switch (grades) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PredictionResponseGrades,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'involvedInteractionTypes': ?involvedInteractionTypes,
      'involvedKpiTypes': ?involvedKpiTypes,
      'involvedRelationships': ?involvedRelationships,
      'mappings': ?mappings?.toMap(),
      'name': ?name,
      'negativeOutcomeExpression': ?negativeOutcomeExpression,
      'positiveOutcomeExpression': ?positiveOutcomeExpression,
      'predictionName': ?predictionName,
      'primaryProfileType': ?primaryProfileType,
      'provisioningState': ?provisioningState,
      'scopeExpression': ?scopeExpression,
      'scoreLabel': ?scoreLabel,
      'systemGeneratedEntities': ?systemGeneratedEntities?.toMap(),
      'tenantId': ?tenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoAnalyze: pulumi.decodeOptional(map['autoAnalyze'], pulumi.decodeBool),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      grades: pulumi.decodeOptional(
        map['grades'],
        (value) =>
            pulumi.decodeObjectList(value, PredictionResponseGrades.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      involvedInteractionTypes: pulumi.decodeOptional(
        map['involvedInteractionTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      involvedKpiTypes: pulumi.decodeOptional(
        map['involvedKpiTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      involvedRelationships: pulumi.decodeOptional(
        map['involvedRelationships'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mappings: pulumi.decodeNullableObject(
        map['mappings'],
        PredictionResponseMappings.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      negativeOutcomeExpression: pulumi.decodeOptional(
        map['negativeOutcomeExpression'],
        pulumi.decodeString,
      ),
      positiveOutcomeExpression: pulumi.decodeOptional(
        map['positiveOutcomeExpression'],
        pulumi.decodeString,
      ),
      predictionName: pulumi.decodeOptional(
        map['predictionName'],
        pulumi.decodeString,
      ),
      primaryProfileType: pulumi.decodeOptional(
        map['primaryProfileType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scopeExpression: pulumi.decodeOptional(
        map['scopeExpression'],
        pulumi.decodeString,
      ),
      scoreLabel: pulumi.decodeOptional(map['scoreLabel'], pulumi.decodeString),
      systemGeneratedEntities: pulumi.decodeNullableObject(
        map['systemGeneratedEntities'],
        PredictionResponseSystemGeneratedEntities.fromMap,
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
