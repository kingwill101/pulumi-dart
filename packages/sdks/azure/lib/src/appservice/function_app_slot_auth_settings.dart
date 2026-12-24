// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_app_slot_auth_settings_active_directory.dart';
import 'function_app_slot_auth_settings_facebook.dart';
import 'function_app_slot_auth_settings_google.dart';
import 'function_app_slot_auth_settings_microsoft.dart';
import 'function_app_slot_auth_settings_twitter.dart';

class const FunctionAppSlotAuthSettings({
  /// An `activeDirectory` block as defined below.
  final pulumi.Input<FunctionAppSlotAuthSettingsActiveDirectory?>?
  activeDirectory,

  /// login parameters to send to the OpenID Connect authorization endpoint when a user logs in. Each parameter must be in the form "key=value".
  final pulumi.Input<Map<String, String>?>? additionalLoginParams,

  /// External URLs that can be redirected to as part of logging in or logging out of the app.
  final pulumi.Input<List<String>?>? allowedExternalRedirectUrls,

  /// The default provider to use when multiple providers have been set up. Possible values are `AzureActiveDirectory`, `Facebook`, `Google`, `MicrosoftAccount` and `Twitter`.
  ///
  /// &gt; **NOTE:** When using multiple providers, the default provider must be set for settings like `unauthenticatedClientAction` to work.
  final pulumi.Input<String?>? defaultProvider,

  /// Is Authentication enabled?
  required final pulumi.Input<bool> enabled,

  /// A `facebook` block as defined below.
  final pulumi.Input<FunctionAppSlotAuthSettingsFacebook?>? facebook,

  /// A `google` block as defined below.
  final pulumi.Input<FunctionAppSlotAuthSettingsGoogle?>? google,

  /// Issuer URI. When using Azure Active Directory, this value is the URI of the directory tenant, e.g. &lt;https://sts.windows.net/{tenant-guid}/&gt;.
  final pulumi.Input<String?>? issuer,

  /// A `microsoft` block as defined below.
  final pulumi.Input<FunctionAppSlotAuthSettingsMicrosoft?>? microsoft,

  /// The runtime version of the Authentication/Authorization module.
  final pulumi.Input<String?>? runtimeVersion,

  /// The number of hours after session token expiration that a session token can be used to call the token refresh API. Defaults to `72`.
  final pulumi.Input<double?>? tokenRefreshExtensionHours,

  /// If enabled the module will durably store platform-specific security tokens that are obtained during login flows. Defaults to `false`.
  final pulumi.Input<bool?>? tokenStoreEnabled,

  /// A `twitter` block as defined below.
  final pulumi.Input<FunctionAppSlotAuthSettingsTwitter?>? twitter,

  /// The action to take when an unauthenticated client attempts to access the app. Possible values are `AllowAnonymous` and `RedirectToLoginPage`.
  final pulumi.Input<String?>? unauthenticatedClientAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionAppSlotAuthSettingsActiveDirectory,
            Map<String, dynamic>
          >(activeDirectory, (value) => value.toMap()),
      'additionalLoginParams': ?additionalLoginParams,
      'allowedExternalRedirectUrls': ?allowedExternalRedirectUrls,
      'defaultProvider': ?defaultProvider,
      'enabled': enabled,
      'facebook':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionAppSlotAuthSettingsFacebook,
            Map<String, dynamic>
          >(facebook, (value) => value.toMap()),
      'google':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionAppSlotAuthSettingsGoogle,
            Map<String, dynamic>
          >(google, (value) => value.toMap()),
      'issuer': ?issuer,
      'microsoft':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionAppSlotAuthSettingsMicrosoft,
            Map<String, dynamic>
          >(microsoft, (value) => value.toMap()),
      'runtimeVersion': ?runtimeVersion,
      'tokenRefreshExtensionHours': ?tokenRefreshExtensionHours,
      'tokenStoreEnabled': ?tokenStoreEnabled,
      'twitter':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionAppSlotAuthSettingsTwitter,
            Map<String, dynamic>
          >(twitter, (value) => value.toMap()),
      'unauthenticatedClientAction': ?unauthenticatedClientAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectory: pulumi.decodeOptionalObjectInput(
        map['activeDirectory'],
        FunctionAppSlotAuthSettingsActiveDirectory.fromMap,
      ),
      additionalLoginParams: pulumi.decodeOptionalInput(
        map['additionalLoginParams'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      allowedExternalRedirectUrls: pulumi.decodeOptionalInput(
        map['allowedExternalRedirectUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultProvider: pulumi.decodeOptionalInput(
        map['defaultProvider'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      facebook: pulumi.decodeOptionalObjectInput(
        map['facebook'],
        FunctionAppSlotAuthSettingsFacebook.fromMap,
      ),
      google: pulumi.decodeOptionalObjectInput(
        map['google'],
        FunctionAppSlotAuthSettingsGoogle.fromMap,
      ),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      microsoft: pulumi.decodeOptionalObjectInput(
        map['microsoft'],
        FunctionAppSlotAuthSettingsMicrosoft.fromMap,
      ),
      runtimeVersion: pulumi.decodeOptionalInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
      tokenRefreshExtensionHours: pulumi.decodeOptionalInput(
        map['tokenRefreshExtensionHours'],
        pulumi.decodeNumber,
      ),
      tokenStoreEnabled: pulumi.decodeOptionalInput(
        map['tokenStoreEnabled'],
        pulumi.decodeBool,
      ),
      twitter: pulumi.decodeOptionalObjectInput(
        map['twitter'],
        FunctionAppSlotAuthSettingsTwitter.fromMap,
      ),
      unauthenticatedClientAction: pulumi.decodeOptionalInput(
        map['unauthenticatedClientAction'],
        pulumi.decodeString,
      ),
    );
  }
}
