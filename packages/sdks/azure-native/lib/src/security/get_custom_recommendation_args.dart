// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_custom_recommendation_args_doc}
/// Arguments for getCustomRecommendation.
/// {@endtemplate}
/// {@macro pulumi_security_get_custom_recommendation_args_doc}
class const GetCustomRecommendationArgs({
  /// Name of the Custom Recommendation.
  required final pulumi.Input<String> customRecommendationName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRecommendationName': customRecommendationName,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRecommendationName: pulumi.decodeInput(
        map['customRecommendationName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
