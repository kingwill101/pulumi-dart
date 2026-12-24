// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_property_definition_response.dart';

/// Configurations for a nested structured data property.
class const GoogleCloudContentwarehouseV1PropertyTypeOptionsResponse({
  /// List of property definitions.
  required final pulumi.Input<
    List<GoogleCloudContentwarehouseV1PropertyDefinitionResponse>
  >
  propertyDefinitions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'propertyDefinitions':
          pulumi.Input.mapInputValue<
            List<GoogleCloudContentwarehouseV1PropertyDefinitionResponse>,
            List<Map<String, dynamic>>
          >(
            propertyDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContentwarehouseV1PropertyDefinitionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      propertyDefinitions: pulumi.decodeInput(
        map['propertyDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContentwarehouseV1PropertyDefinitionResponse.fromMap,
        ),
      ),
    );
  }
}
