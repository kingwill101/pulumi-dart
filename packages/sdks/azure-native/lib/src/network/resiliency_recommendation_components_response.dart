// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_resiliency_recommendation_response.dart';

/// Gateway Resiliency based Recommendations
class const ResiliencyRecommendationComponentsResponse({
  /// Current Score of the gateway
  final pulumi.Input<String?>? currentScore,

  /// Max score that the gateway can achieve if the specified recommendation is applied
  final pulumi.Input<String?>? maxScore,

  /// Name of the Resiliency based Recommendation Component
  final pulumi.Input<String?>? name,

  /// List of Gateway Resiliency based Recommendations
  final pulumi.Input<List<GatewayResiliencyRecommendationResponse>?>?
  recommendations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentScore': ?currentScore,
      'maxScore': ?maxScore,
      'name': ?name,
      'recommendations':
          ?pulumi.Input.mapOptionalInputValue<
            List<GatewayResiliencyRecommendationResponse>,
            List<Map<String, dynamic>>
          >(
            recommendations,
            (value) =>
                pulumi.Input.encodeList<
                  GatewayResiliencyRecommendationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentScore: pulumi.decodeOptionalInput(
        map['currentScore'],
        pulumi.decodeString,
      ),
      maxScore: pulumi.decodeOptionalInput(
        map['maxScore'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recommendations: pulumi.decodeOptionalInput(
        map['recommendations'],
        (value) => pulumi.decodeObjectList(
          value,
          GatewayResiliencyRecommendationResponse.fromMap,
        ),
      ),
    );
  }
}
