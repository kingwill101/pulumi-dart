// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_attribute.dart';

class const GoogleCloudApigeeV1ReportProperty({
  /// name of the property
  final pulumi.Input<String?>? property,

  /// property values
  final pulumi.Input<List<GoogleCloudApigeeV1Attribute>?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'property': ?property,
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudApigeeV1Attribute>,
            List<Map<String, dynamic>>
          >(
            value,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1Attribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      property: pulumi.decodeOptionalInput(
        map['property'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1Attribute.fromMap,
        ),
      ),
    );
  }
}
