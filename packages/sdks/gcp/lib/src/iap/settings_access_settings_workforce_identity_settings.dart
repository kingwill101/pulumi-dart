// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'settings_access_settings_workforce_identity_settings_oauth2.dart';

class const SettingsAccessSettingsWorkforceIdentitySettings({
  /// OAuth 2.0 settings for IAP to perform OIDC flow with workforce identity
  /// federation services.
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedAccessSettingsWorkforceIdentitySettingsOauth2"&gt;&lt;/a&gt;The `oauth2` block supports:
  final pulumi.Input<SettingsAccessSettingsWorkforceIdentitySettingsOauth2?>?
  oauth2,

  /// The workforce pool resources. Only one workforce pool is accepted.
  final pulumi.Input<String?>? workforcePools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oauth2':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsAccessSettingsWorkforceIdentitySettingsOauth2,
            Map<String, dynamic>
          >(oauth2, (value) => value.toMap()),
      'workforcePools': ?workforcePools,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oauth2: pulumi.decodeOptionalObjectInput(
        map['oauth2'],
        SettingsAccessSettingsWorkforceIdentitySettingsOauth2.fromMap,
      ),
      workforcePools: pulumi.decodeOptionalInput(
        map['workforcePools'],
        pulumi.decodeString,
      ),
    );
  }
}
