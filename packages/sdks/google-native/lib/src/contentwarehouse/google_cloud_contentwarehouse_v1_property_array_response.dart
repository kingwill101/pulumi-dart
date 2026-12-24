// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_property_response.dart';

/// Property values.
class const GoogleCloudContentwarehouseV1PropertyArrayResponse({
  /// List of property values.
  required final pulumi.Input<
    List<GoogleCloudContentwarehouseV1PropertyResponse>
  >
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          pulumi.Input.mapInputValue<
            List<GoogleCloudContentwarehouseV1PropertyResponse>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContentwarehouseV1PropertyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContentwarehouseV1PropertyResponse.fromMap,
        ),
      ),
    );
  }
}
