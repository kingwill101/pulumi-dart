// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_property_response.dart';

/// Message for compatibility with legacy Edge specification for Java Properties object in JSON.
class const GoogleCloudApigeeV1PropertiesResponse({
  /// List of all properties in the object
  required final pulumi.Input<List<GoogleCloudApigeeV1PropertyResponse>>
  property,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'property':
          pulumi.Input.mapInputValue<
            List<GoogleCloudApigeeV1PropertyResponse>,
            List<Map<String, dynamic>>
          >(
            property,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1PropertyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      property: pulumi.decodeInput(
        map['property'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1PropertyResponse.fromMap,
        ),
      ),
    );
  }
}
