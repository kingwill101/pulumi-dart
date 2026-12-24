// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_advisor_get_recommendations_get_recommendations_args_doc}
/// Arguments for getRecommendations.
/// {@endtemplate}
/// {@macro pulumi_advisor_get_recommendations_get_recommendations_args_doc}
class const GetRecommendationsArgs({
  /// Specifies a list of categories in which the Advisor Recommendations will be listed. Possible values are `HighAvailability`, `Security`, `Performance`, `Cost` and `OperationalExcellence`.
  final pulumi.Input<List<String>?>? filterByCategories,

  /// Specifies a list of recommendation types about which the Advisor Recommendations will be listed.
  final pulumi.Input<List<String>?>? filterByRecommendationTypeGuids,

  /// Specifies a list of resource groups about which the Advisor Recommendations will be listed.
  final pulumi.Input<List<String>?>? filterByResourceGroups,

  /// Specifies a list of resource about which the Advisor Recommendations will be listed.
  final pulumi.Input<List<String>?>? filterByResourceIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filterByCategories': ?filterByCategories,
      'filterByRecommendationTypeGuids': ?filterByRecommendationTypeGuids,
      'filterByResourceGroups': ?filterByResourceGroups,
      'filterByResourceIds': ?filterByResourceIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterByCategories: pulumi.decodeOptionalInput(
        map['filterByCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filterByRecommendationTypeGuids: pulumi.decodeOptionalInput(
        map['filterByRecommendationTypeGuids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filterByResourceGroups: pulumi.decodeOptionalInput(
        map['filterByResourceGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filterByResourceIds: pulumi.decodeOptionalInput(
        map['filterByResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
