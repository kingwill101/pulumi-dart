// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resiliency Recommendation details
class const GatewayResiliencyRecommendationResponse({
  /// Link to the public documentation for the associated recommendation
  final pulumi.Input<String?>? callToActionLink,

  /// Acton items to apply the recommendation
  final pulumi.Input<String?>? callToActionText,

  /// Recommendation Id
  final pulumi.Input<String?>? recommendationId,

  /// Recommendation details
  final pulumi.Input<String?>? recommendationText,

  /// Recommendation Title
  final pulumi.Input<String?>? recommendationTitle,

  /// Impact associated with the recommendation
  final pulumi.Input<String?>? severity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'callToActionLink': ?callToActionLink,
      'callToActionText': ?callToActionText,
      'recommendationId': ?recommendationId,
      'recommendationText': ?recommendationText,
      'recommendationTitle': ?recommendationTitle,
      'severity': ?severity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      callToActionLink: pulumi.decodeOptionalInput(
        map['callToActionLink'],
        pulumi.decodeString,
      ),
      callToActionText: pulumi.decodeOptionalInput(
        map['callToActionText'],
        pulumi.decodeString,
      ),
      recommendationId: pulumi.decodeOptionalInput(
        map['recommendationId'],
        pulumi.decodeString,
      ),
      recommendationText: pulumi.decodeOptionalInput(
        map['recommendationText'],
        pulumi.decodeString,
      ),
      recommendationTitle: pulumi.decodeOptionalInput(
        map['recommendationTitle'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeOptionalInput(
        map['severity'],
        pulumi.decodeString,
      ),
    );
  }
}
