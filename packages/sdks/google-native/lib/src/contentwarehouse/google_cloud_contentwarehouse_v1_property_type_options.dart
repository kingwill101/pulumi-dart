// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_property_definition.dart';

/// Configurations for a nested structured data property.
class const GoogleCloudContentwarehouseV1PropertyTypeOptions({
  /// List of property definitions.
  required final pulumi.Input<
    List<GoogleCloudContentwarehouseV1PropertyDefinition>
  >
  propertyDefinitions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'propertyDefinitions':
          pulumi.Input.mapInputValue<
            List<GoogleCloudContentwarehouseV1PropertyDefinition>,
            List<Map<String, dynamic>>
          >(
            propertyDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContentwarehouseV1PropertyDefinition,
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
          GoogleCloudContentwarehouseV1PropertyDefinition.fromMap,
        ),
      ),
    );
  }
}
