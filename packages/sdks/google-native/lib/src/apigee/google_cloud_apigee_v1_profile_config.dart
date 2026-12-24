// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_profile_config_category.dart';

/// ProfileConfig defines a set of categories and policies which will be used to compute security score.
class const GoogleCloudApigeeV1ProfileConfig({
  /// List of categories of profile config.
  final pulumi.Input<List<GoogleCloudApigeeV1ProfileConfigCategory>?>?
  categories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categories':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudApigeeV1ProfileConfigCategory>,
            List<Map<String, dynamic>>
          >(
            categories,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1ProfileConfigCategory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categories: pulumi.decodeOptionalInput(
        map['categories'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1ProfileConfigCategory.fromMap,
        ),
      ),
    );
  }
}
