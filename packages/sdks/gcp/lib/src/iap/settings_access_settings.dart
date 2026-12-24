// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'settings_access_settings_allowed_domains_settings.dart';
import 'settings_access_settings_cors_settings.dart';
import 'settings_access_settings_gcip_settings.dart';
import 'settings_access_settings_oauth_settings.dart';
import 'settings_access_settings_reauth_settings.dart';
import 'settings_access_settings_workforce_identity_settings.dart';

class const SettingsAccessSettings({
  /// Settings to configure and enable allowed domains.
  /// Structure is documented below.
  final pulumi.Input<SettingsAccessSettingsAllowedDomainsSettings?>?
  allowedDomainsSettings,

  /// Configuration to allow cross-origin requests via IAP.
  /// Structure is documented below.
  final pulumi.Input<SettingsAccessSettingsCorsSettings?>? corsSettings,

  /// GCIP claims and endpoint configurations for 3p identity providers.
  /// * Enabling gcipSetting significantly changes the way IAP authenticates users. Identity Platform does not support IAM, so IAP will not enforce any IAM policies for requests to your application.
  /// Structure is documented below.
  final pulumi.Input<SettingsAccessSettingsGcipSettings?>? gcipSettings,

  /// Identity sources that IAP can use to authenticate the end user. Only one identity source
  /// can be configured. The possible values are:
  /// * `WORKFORCE_IDENTITY_FEDERATION`: Use external identities set up on Google Cloud Workforce
  /// Identity Federation.
  /// Each value may be one of: `WORKFORCE_IDENTITY_FEDERATION`.
  final pulumi.Input<List<String>?>? identitySources,

  /// Settings to configure IAP's OAuth behavior.
  /// Structure is documented below.
  final pulumi.Input<SettingsAccessSettingsOauthSettings?>? oauthSettings,

  /// Settings to configure reauthentication policies in IAP.
  /// Structure is documented below.
  final pulumi.Input<SettingsAccessSettingsReauthSettings?>? reauthSettings,

  /// Settings to configure the workforce identity federation, including workforce pools
  /// and OAuth 2.0 settings.
  /// Structure is documented below.
  final pulumi.Input<SettingsAccessSettingsWorkforceIdentitySettings?>?
  workforceIdentitySettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedDomainsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsAccessSettingsAllowedDomainsSettings,
            Map<String, dynamic>
          >(allowedDomainsSettings, (value) => value.toMap()),
      'corsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsAccessSettingsCorsSettings,
            Map<String, dynamic>
          >(corsSettings, (value) => value.toMap()),
      'gcipSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsAccessSettingsGcipSettings,
            Map<String, dynamic>
          >(gcipSettings, (value) => value.toMap()),
      'identitySources': ?identitySources,
      'oauthSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsAccessSettingsOauthSettings,
            Map<String, dynamic>
          >(oauthSettings, (value) => value.toMap()),
      'reauthSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsAccessSettingsReauthSettings,
            Map<String, dynamic>
          >(reauthSettings, (value) => value.toMap()),
      'workforceIdentitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            SettingsAccessSettingsWorkforceIdentitySettings,
            Map<String, dynamic>
          >(workforceIdentitySettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedDomainsSettings: pulumi.decodeOptionalObjectInput(
        map['allowedDomainsSettings'],
        SettingsAccessSettingsAllowedDomainsSettings.fromMap,
      ),
      corsSettings: pulumi.decodeOptionalObjectInput(
        map['corsSettings'],
        SettingsAccessSettingsCorsSettings.fromMap,
      ),
      gcipSettings: pulumi.decodeOptionalObjectInput(
        map['gcipSettings'],
        SettingsAccessSettingsGcipSettings.fromMap,
      ),
      identitySources: pulumi.decodeOptionalInput(
        map['identitySources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      oauthSettings: pulumi.decodeOptionalObjectInput(
        map['oauthSettings'],
        SettingsAccessSettingsOauthSettings.fromMap,
      ),
      reauthSettings: pulumi.decodeOptionalObjectInput(
        map['reauthSettings'],
        SettingsAccessSettingsReauthSettings.fromMap,
      ),
      workforceIdentitySettings: pulumi.decodeOptionalObjectInput(
        map['workforceIdentitySettings'],
        SettingsAccessSettingsWorkforceIdentitySettings.fromMap,
      ),
    );
  }
}
