// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_models_model_summary.dart';

/// Result data returned by getModels.
class const GetModelsResult({
  final String? byCustomizationType,
  final String? byInferenceType,
  final String? byOutputModality,
  final String? byProvider,

  /// AWS region.
  final String? id,

  /// List of model summary objects. See `modelSummaries`.
  final List<GetModelsModelSummary>? modelSummaries,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'byCustomizationType': ?byCustomizationType,
      'byInferenceType': ?byInferenceType,
      'byOutputModality': ?byOutputModality,
      'byProvider': ?byProvider,
      'id': ?id,
      'modelSummaries': ?switch (modelSummaries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetModelsModelSummary, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      byCustomizationType: pulumi.decodeOptional(
        map['byCustomizationType'],
        pulumi.decodeString,
      ),
      byInferenceType: pulumi.decodeOptional(
        map['byInferenceType'],
        pulumi.decodeString,
      ),
      byOutputModality: pulumi.decodeOptional(
        map['byOutputModality'],
        pulumi.decodeString,
      ),
      byProvider: pulumi.decodeOptional(map['byProvider'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modelSummaries: pulumi.decodeOptional(
        map['modelSummaries'],
        (value) =>
            pulumi.decodeObjectList(value, GetModelsModelSummary.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
