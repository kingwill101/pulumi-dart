// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_property.dart';

/// Message for compatibility with legacy Edge specification for Java Properties object in JSON.
class const GoogleCloudApigeeV1Properties({
  /// List of all properties in the object
  final pulumi.Input<List<GoogleCloudApigeeV1Property>?>? property,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'property':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudApigeeV1Property>,
            List<Map<String, dynamic>>
          >(
            property,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1Property,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      property: pulumi.decodeOptionalInput(
        map['property'],
        (value) =>
            pulumi.decodeObjectList(value, GoogleCloudApigeeV1Property.fromMap),
      ),
    );
  }
}
