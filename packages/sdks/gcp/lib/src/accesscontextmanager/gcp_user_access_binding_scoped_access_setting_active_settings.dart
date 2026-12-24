// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gcp_user_access_binding_scoped_access_setting_active_settings_session_settings.dart';

class const GcpUserAccessBindingScopedAccessSettingActiveSettings({
  /// Optional. Access level that a user must have to be granted access. Only one access level is supported, not multiple. This repeated field must have exactly one element. Example: "accessPolicies/9522/accessLevels/device_trusted"
  final pulumi.Input<List<String>?>? accessLevels,

  /// Optional. Session settings applied to user access on a given AccessScope.
  /// Structure is documented below.
  final pulumi.Input<
    GcpUserAccessBindingScopedAccessSettingActiveSettingsSessionSettings?
  >?
  sessionSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLevels': ?accessLevels,
      'sessionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GcpUserAccessBindingScopedAccessSettingActiveSettingsSessionSettings,
            Map<String, dynamic>
          >(sessionSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLevels: pulumi.decodeOptionalInput(
        map['accessLevels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sessionSettings: pulumi.decodeOptionalObjectInput(
        map['sessionSettings'],
        GcpUserAccessBindingScopedAccessSettingActiveSettingsSessionSettings
            .fromMap,
      ),
    );
  }
}
