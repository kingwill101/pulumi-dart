// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resiliency_recommendation_components_response.dart';

/// Result data returned by getVirtualNetworkGatewayResiliencyInformation.
class const GetVirtualNetworkGatewayResiliencyInformationResult({
  /// List of Resiliency based Recommendation Components for the gateway
  final List<ResiliencyRecommendationComponentsResponse>? components,

  /// Timestamp denoting the last time when the resiliency score was computed for the gateway
  final String? lastComputedTime,

  /// Maximum increase expected in the score if all of the recommendations are applied for the gateway
  final String? maxScoreFromRecommendations,

  /// Minimum increase expected in the score if the at least one of the recommendations is applied for the gateway
  final String? minScoreFromRecommendations,

  /// Timestamp denoting the next eligible time to re-compute the resiliency score for the gateway
  final String? nextEligibleComputeTime,

  /// Current Resiliency Score for the gateway
  final String? overallScore,

  /// Update in the Resiliency Score for the gateway from the last computed score
  final String? scoreChange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'components': ?switch (components) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResiliencyRecommendationComponentsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'lastComputedTime': ?lastComputedTime,
      'maxScoreFromRecommendations': ?maxScoreFromRecommendations,
      'minScoreFromRecommendations': ?minScoreFromRecommendations,
      'nextEligibleComputeTime': ?nextEligibleComputeTime,
      'overallScore': ?overallScore,
      'scoreChange': ?scoreChange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      components: pulumi.decodeOptional(
        map['components'],
        (value) => pulumi.decodeObjectList(
          value,
          ResiliencyRecommendationComponentsResponse.fromMap,
        ),
      ),
      lastComputedTime: pulumi.decodeOptional(
        map['lastComputedTime'],
        pulumi.decodeString,
      ),
      maxScoreFromRecommendations: pulumi.decodeOptional(
        map['maxScoreFromRecommendations'],
        pulumi.decodeString,
      ),
      minScoreFromRecommendations: pulumi.decodeOptional(
        map['minScoreFromRecommendations'],
        pulumi.decodeString,
      ),
      nextEligibleComputeTime: pulumi.decodeOptional(
        map['nextEligibleComputeTime'],
        pulumi.decodeString,
      ),
      overallScore: pulumi.decodeOptional(
        map['overallScore'],
        pulumi.decodeString,
      ),
      scoreChange: pulumi.decodeOptional(
        map['scoreChange'],
        pulumi.decodeString,
      ),
    );
  }
}
