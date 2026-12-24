// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_application_configuration_environment_properties_property_group.dart';

class const ApplicationApplicationConfigurationEnvironmentProperties({
  /// Execution property groups. See `propertyGroup` Block below.
  required final pulumi.Input<
    List<ApplicationApplicationConfigurationEnvironmentPropertiesPropertyGroup>
  >
  propertyGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'propertyGroups':
          pulumi.Input.mapInputValue<
            List<
              ApplicationApplicationConfigurationEnvironmentPropertiesPropertyGroup
            >,
            List<Map<String, dynamic>>
          >(
            propertyGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationApplicationConfigurationEnvironmentPropertiesPropertyGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      propertyGroups: pulumi.decodeInput(
        map['propertyGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationApplicationConfigurationEnvironmentPropertiesPropertyGroup
              .fromMap,
        ),
      ),
    );
  }
}
