// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'canonical_profile_definition_response.dart';
import 'prediction_distribution_definition_response.dart';

/// Result data returned by getPredictionTrainingResults.
class const GetPredictionTrainingResultsResult({
  /// Canonical profiles.
  final List<CanonicalProfileDefinitionResponse>? canonicalProfiles,

  /// Prediction distribution.
  final PredictionDistributionDefinitionResponse? predictionDistribution,

  /// Instance count of the primary profile.
  final double? primaryProfileInstanceCount,

  /// Score name.
  final String? scoreName,

  /// The hub name.
  final String? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canonicalProfiles': ?switch (canonicalProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CanonicalProfileDefinitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'predictionDistribution': ?predictionDistribution?.toMap(),
      'primaryProfileInstanceCount': ?primaryProfileInstanceCount,
      'scoreName': ?scoreName,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canonicalProfiles: pulumi.decodeOptional(
        map['canonicalProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          CanonicalProfileDefinitionResponse.fromMap,
        ),
      ),
      predictionDistribution: pulumi.decodeNullableObject(
        map['predictionDistribution'],
        PredictionDistributionDefinitionResponse.fromMap,
      ),
      primaryProfileInstanceCount: pulumi.decodeOptional(
        map['primaryProfileInstanceCount'],
        pulumi.decodeNumber,
      ),
      scoreName: pulumi.decodeOptional(map['scoreName'], pulumi.decodeString),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
    );
  }
}
