// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_timestamp_value_response.dart';

/// Timestamp values.
class const GoogleCloudContentwarehouseV1TimestampArrayResponse({
  /// List of timestamp values.
  required final pulumi.Input<
    List<GoogleCloudContentwarehouseV1TimestampValueResponse>
  >
  values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'values':
          pulumi.Input.mapInputValue<
            List<GoogleCloudContentwarehouseV1TimestampValueResponse>,
            List<Map<String, dynamic>>
          >(
            values,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContentwarehouseV1TimestampValueResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContentwarehouseV1TimestampValueResponse.fromMap,
        ),
      ),
    );
  }
}
