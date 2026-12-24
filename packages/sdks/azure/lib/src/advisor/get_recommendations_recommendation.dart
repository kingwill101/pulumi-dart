// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRecommendationsRecommendation({
  /// The category of the recommendation.
  required final pulumi.Input<String> category,

  /// The description of the issue or the opportunity identified by the recommendation.
  required final pulumi.Input<String> description,

  /// The name of the Advisor Recommendation.
  required final pulumi.Input<String> id,

  /// The business impact of the recommendation.
  required final pulumi.Input<String> impact,

  /// The name of the Advisor Recommendation.
  required final pulumi.Input<String> recommendationName,

  /// The recommendation type id of the Advisor Recommendation.
  required final pulumi.Input<String> recommendationTypeId,

  /// The name of the identified resource of the Advisor Recommendation.
  required final pulumi.Input<String> resourceName,

  /// The type of the identified resource of the Advisor Recommendation.
  required final pulumi.Input<String> resourceType,

  /// A list of Advisor Suppression names of the Advisor Recommendation.
  required final pulumi.Input<List<String>> suppressionNames,

  /// The most recent time that Advisor checked the validity of the recommendation..
  required final pulumi.Input<String> updatedTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'description': description,
      'id': id,
      'impact': impact,
      'recommendationName': recommendationName,
      'recommendationTypeId': recommendationTypeId,
      'resourceName': resourceName,
      'resourceType': resourceType,
      'suppressionNames': suppressionNames,
      'updatedTime': updatedTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      impact: pulumi.decodeInput(map['impact'], pulumi.decodeString),
      recommendationName: pulumi.decodeInput(
        map['recommendationName'],
        pulumi.decodeString,
      ),
      recommendationTypeId: pulumi.decodeInput(
        map['recommendationTypeId'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      suppressionNames: pulumi.decodeInput(
        map['suppressionNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedTime: pulumi.decodeInput(map['updatedTime'], pulumi.decodeString),
    );
  }
}
