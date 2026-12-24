// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_properties.dart';

/// {@template pulumi_portal_user_settings_with_location_args_doc}
/// The set of arguments for UserSettingsWithLocation.
/// {@endtemplate}
/// {@macro pulumi_portal_user_settings_with_location_args_doc}
class const UserSettingsWithLocationArgs({
  /// The provider location
  required final pulumi.Input<String> location,

  /// The cloud shell user settings properties.
  required final pulumi.Input<UserProperties> properties,

  /// The name of the user settings
  final pulumi.Input<String?>? userSettingsName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'properties':
          pulumi.Input.mapInputValue<UserProperties, Map<String, dynamic>>(
            properties,
            (value) => value.toMap(),
          ),
      'userSettingsName': ?userSettingsName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        UserProperties.fromMap,
      ),
      userSettingsName: pulumi.decodeOptionalInput(
        map['userSettingsName'],
        pulumi.decodeString,
      ),
    );
  }
}
