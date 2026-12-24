// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_feature_view_feature_registry_source_feature_group_response.dart';

/// A Feature Registry source for features that need to be synced to Online Store.
class const GoogleCloudAiplatformV1beta1FeatureViewFeatureRegistrySourceResponse({
  /// List of features that need to be synced to Online Store.
  required final pulumi.Input<
    List<
      GoogleCloudAiplatformV1beta1FeatureViewFeatureRegistrySourceFeatureGroupResponse
    >
  >
  featureGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureGroups':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudAiplatformV1beta1FeatureViewFeatureRegistrySourceFeatureGroupResponse
            >,
            List<Map<String, dynamic>>
          >(
            featureGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1beta1FeatureViewFeatureRegistrySourceFeatureGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureGroups: pulumi.decodeInput(
        map['featureGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1FeatureViewFeatureRegistrySourceFeatureGroupResponse
              .fromMap,
        ),
      ),
    );
  }
}
