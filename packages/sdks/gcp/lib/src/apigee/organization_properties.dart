// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_properties_property.dart';

class const OrganizationProperties({
  /// List of all properties in the object.
  /// Structure is documented below.
  final pulumi.Input<List<OrganizationPropertiesProperty>?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            List<OrganizationPropertiesProperty>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  OrganizationPropertiesProperty,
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
          OrganizationPropertiesProperty.fromMap,
        ),
      ),
    );
  }
}
