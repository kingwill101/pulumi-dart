// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_settings_properties_response.dart';

/// Azure query for the update configuration.
class const ConfigurationAssignmentFilterPropertiesResponse({
  /// List of locations to scope the query to.
  final pulumi.Input<List<String>?>? locations,

  /// List of allowed operating systems.
  final pulumi.Input<List<String>?>? osTypes,

  /// List of allowed resource groups.
  final pulumi.Input<List<String>?>? resourceGroups,

  /// List of allowed resources.
  final pulumi.Input<List<String>?>? resourceTypes,

  /// Tag settings for the VM.
  final pulumi.Input<TagSettingsPropertiesResponse?>? tagSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locations': ?locations,
      'osTypes': ?osTypes,
      'resourceGroups': ?resourceGroups,
      'resourceTypes': ?resourceTypes,
      'tagSettings':
          ?pulumi.Input.mapOptionalInputValue<
            TagSettingsPropertiesResponse,
            Map<String, dynamic>
          >(tagSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      osTypes: pulumi.decodeOptionalInput(
        map['osTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroups: pulumi.decodeOptionalInput(
        map['resourceGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceTypes: pulumi.decodeOptionalInput(
        map['resourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagSettings: pulumi.decodeOptionalObjectInput(
        map['tagSettings'],
        TagSettingsPropertiesResponse.fromMap,
      ),
    );
  }
}
