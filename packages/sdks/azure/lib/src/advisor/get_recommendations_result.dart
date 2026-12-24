// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_recommendations_recommendation.dart';

/// Result data returned by getRecommendations.
class const GetRecommendationsResult({
  final List<String>? filterByCategories,
  final List<String>? filterByRecommendationTypeGuids,
  final List<String>? filterByResourceGroups,
  final List<String>? filterByResourceIds,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// One or more `recommendations` blocks as defined below.
  final List<GetRecommendationsRecommendation>? recommendations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filterByCategories': ?filterByCategories,
      'filterByRecommendationTypeGuids': ?filterByRecommendationTypeGuids,
      'filterByResourceGroups': ?filterByResourceGroups,
      'filterByResourceIds': ?filterByResourceIds,
      'id': ?id,
      'recommendations': ?switch (recommendations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRecommendationsRecommendation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterByCategories: pulumi.decodeOptional(
        map['filterByCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filterByRecommendationTypeGuids: pulumi.decodeOptional(
        map['filterByRecommendationTypeGuids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filterByResourceGroups: pulumi.decodeOptional(
        map['filterByResourceGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filterByResourceIds: pulumi.decodeOptional(
        map['filterByResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      recommendations: pulumi.decodeOptional(
        map['recommendations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRecommendationsRecommendation.fromMap,
        ),
      ),
    );
  }
}
