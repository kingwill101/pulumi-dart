// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_portal_get_user_settings_with_location_args_doc}
/// Arguments for getUserSettingsWithLocation.
/// {@endtemplate}
/// {@macro pulumi_portal_get_user_settings_with_location_args_doc}
class const GetUserSettingsWithLocationArgs({
  /// The provider location
  required final pulumi.Input<String> location,

  /// The name of the user settings
  required final pulumi.Input<String> userSettingsName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'userSettingsName': userSettingsName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      userSettingsName: pulumi.decodeInput(
        map['userSettingsName'],
        pulumi.decodeString,
      ),
    );
  }
}
