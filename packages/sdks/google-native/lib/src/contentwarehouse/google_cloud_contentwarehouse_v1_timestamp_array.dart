// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_timestamp_value.dart';

/// Timestamp values.
class const GoogleCloudContentwarehouseV1TimestampArray({
  /// List of timestamp values.
  final pulumi.Input<List<GoogleCloudContentwarehouseV1TimestampValue>?>?
  values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'values':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudContentwarehouseV1TimestampValue>,
            List<Map<String, dynamic>>
          >(
            values,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContentwarehouseV1TimestampValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContentwarehouseV1TimestampValue.fromMap,
        ),
      ),
    );
  }
}
