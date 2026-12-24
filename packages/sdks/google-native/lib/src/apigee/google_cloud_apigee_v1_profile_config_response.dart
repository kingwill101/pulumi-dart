// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_profile_config_category_response.dart';

/// ProfileConfig defines a set of categories and policies which will be used to compute security score.
class const GoogleCloudApigeeV1ProfileConfigResponse({
  /// List of categories of profile config.
  required final pulumi.Input<
    List<GoogleCloudApigeeV1ProfileConfigCategoryResponse>
  >
  categories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categories':
          pulumi.Input.mapInputValue<
            List<GoogleCloudApigeeV1ProfileConfigCategoryResponse>,
            List<Map<String, dynamic>>
          >(
            categories,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1ProfileConfigCategoryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categories: pulumi.decodeInput(
        map['categories'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1ProfileConfigCategoryResponse.fromMap,
        ),
      ),
    );
  }
}
