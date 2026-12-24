// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_property.dart';

/// Property values.
class const GoogleCloudContentwarehouseV1PropertyArray({
  /// List of property values.
  final pulumi.Input<List<GoogleCloudContentwarehouseV1Property>?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudContentwarehouseV1Property>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContentwarehouseV1Property,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContentwarehouseV1Property.fromMap,
        ),
      ),
    );
  }
}
