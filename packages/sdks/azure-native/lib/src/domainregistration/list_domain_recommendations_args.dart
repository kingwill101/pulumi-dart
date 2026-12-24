// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_domainregistration_list_domain_recommendations_args_doc}
/// Arguments for listDomainRecommendations.
/// {@endtemplate}
/// {@macro pulumi_domainregistration_list_domain_recommendations_args_doc}
class const ListDomainRecommendationsArgs({
  /// Keywords to be used for generating domain recommendations.
  final pulumi.Input<String?>? keywords,

  /// Maximum number of recommendations.
  final pulumi.Input<int?>? maxDomainRecommendations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keywords': ?keywords,
      'maxDomainRecommendations': ?maxDomainRecommendations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keywords: pulumi.decodeOptionalInput(
        map['keywords'],
        pulumi.decodeString,
      ),
      maxDomainRecommendations: pulumi.decodeOptionalInput(
        map['maxDomainRecommendations'],
        pulumi.decodeInt,
      ),
    );
  }
}
