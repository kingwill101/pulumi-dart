// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_properties.dart';

/// {@template pulumi_portal_user_settings_args_doc}
/// The set of arguments for UserSettings.
/// {@endtemplate}
/// {@macro pulumi_portal_user_settings_args_doc}
class const UserSettingsArgs({
  /// The cloud shell user settings properties.
  required final pulumi.Input<UserProperties> properties,

  /// The name of the user settings
  final pulumi.Input<String?>? userSettingsName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
