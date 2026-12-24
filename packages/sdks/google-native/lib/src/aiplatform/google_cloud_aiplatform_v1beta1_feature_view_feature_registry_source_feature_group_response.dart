// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Features belonging to a single feature group that will be synced to Online Store.
class const GoogleCloudAiplatformV1beta1FeatureViewFeatureRegistrySourceFeatureGroupResponse({
  /// Identifier of the feature group.
  required final pulumi.Input<String> featureGroupId,

  /// Identifiers of features under the feature group.
  required final pulumi.Input<List<String>> featureIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureGroupId': featureGroupId,
      'featureIds': featureIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureGroupId: pulumi.decodeInput(
        map['featureGroupId'],
        pulumi.decodeString,
      ),
      featureIds: pulumi.decodeInput(
        map['featureIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
