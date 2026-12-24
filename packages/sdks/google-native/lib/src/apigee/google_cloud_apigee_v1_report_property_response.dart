// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_attribute_response.dart';

class const GoogleCloudApigeeV1ReportPropertyResponse({
  /// name of the property
  required final pulumi.Input<String> property,

  /// property values
  required final pulumi.Input<List<GoogleCloudApigeeV1AttributeResponse>> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'property': property,
      'value':
          pulumi.Input.mapInputValue<
            List<GoogleCloudApigeeV1AttributeResponse>,
            List<Map<String, dynamic>>
          >(
            value,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1AttributeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      property: pulumi.decodeInput(map['property'], pulumi.decodeString),
      value: pulumi.decodeInput(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1AttributeResponse.fromMap,
        ),
      ),
    );
  }
}
