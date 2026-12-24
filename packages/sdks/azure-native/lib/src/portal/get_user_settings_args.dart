// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_portal_get_user_settings_args_doc}
/// Arguments for getUserSettings.
/// {@endtemplate}
/// {@macro pulumi_portal_get_user_settings_args_doc}
class const GetUserSettingsArgs({
  /// The name of the user settings
  required final pulumi.Input<String> userSettingsName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'userSettingsName': userSettingsName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userSettingsName: pulumi.decodeInput(
        map['userSettingsName'],
        pulumi.decodeString,
      ),
    );
  }
}
