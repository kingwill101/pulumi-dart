// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_properties_property.dart';

class const EnvironmentProperties({
  /// List of all properties in the object.
  /// Structure is documented below.
  final pulumi.Input<List<EnvironmentPropertiesProperty>?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentPropertiesProperty>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentPropertiesProperty,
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
          EnvironmentPropertiesProperty.fromMap,
        ),
      ),
    );
  }
}
