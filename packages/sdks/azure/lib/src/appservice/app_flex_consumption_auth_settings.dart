// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_flex_consumption_auth_settings_active_directory.dart';
import 'app_flex_consumption_auth_settings_facebook.dart';
import 'app_flex_consumption_auth_settings_github.dart';
import 'app_flex_consumption_auth_settings_google.dart';
import 'app_flex_consumption_auth_settings_microsoft.dart';
import 'app_flex_consumption_auth_settings_twitter.dart';

class const AppFlexConsumptionAuthSettings({
  /// An `activeDirectory` block as defined above.
  final pulumi.Input<AppFlexConsumptionAuthSettingsActiveDirectory?>?
  activeDirectory,

  /// Specifies a map of login Parameters to send to the OpenID Connect authorization endpoint when a user logs in.
  final pulumi.Input<Map<String, String>?>? additionalLoginParameters,

  /// Specifies a list of External URLs that can be redirected to as part of logging in or logging out of the Linux Web App.
  final pulumi.Input<List<String>?>? allowedExternalRedirectUrls,

  /// The default authentication provider to use when multiple providers are configured. Possible values include: `AzureActiveDirectory`, `Facebook`, `Google`, `MicrosoftAccount`, `Twitter`, `Github`
  ///
  /// &gt; **Note:** This setting is only needed if multiple providers are configured, and the `unauthenticatedClientAction` is set to "RedirectToLoginPage".
  final pulumi.Input<String?>? defaultProvider,

  /// Should the Authentication / Authorization feature be enabled for the Linux Web App?
  required final pulumi.Input<bool> enabled,

  /// A `facebook` block as defined below.
  final pulumi.Input<AppFlexConsumptionAuthSettingsFacebook?>? facebook,

  /// A `github` block as defined below.
  final pulumi.Input<AppFlexConsumptionAuthSettingsGithub?>? github,

  /// A `google` block as defined below.
  final pulumi.Input<AppFlexConsumptionAuthSettingsGoogle?>? google,

  /// The OpenID Connect Issuer URI that represents the entity which issues access tokens for this Linux Web App.
  ///
  /// &gt; **Note:** When using Azure Active Directory, this value is the URI of the directory tenant, e.g. &lt;https://sts.windows.net/{tenant-guid}/&gt;.
  final pulumi.Input<String?>? issuer,

  /// A `microsoft` block as defined below.
  final pulumi.Input<AppFlexConsumptionAuthSettingsMicrosoft?>? microsoft,

  /// The RuntimeVersion of the Authentication / Authorization feature in use for the Linux Web App.
  final pulumi.Input<String?>? runtimeVersion,

  /// The number of hours after session token expiration that a session token can be used to call the token refresh API. Defaults to `72` hours.
  final pulumi.Input<double?>? tokenRefreshExtensionHours,

  /// Should the Linux Web App durably store platform-specific security tokens that are obtained during login flows? Defaults to `false`.
  final pulumi.Input<bool?>? tokenStoreEnabled,

  /// A `twitter` block as defined below.
  final pulumi.Input<AppFlexConsumptionAuthSettingsTwitter?>? twitter,

  /// The action to take when an unauthenticated client attempts to access the app. Possible values include: `RedirectToLoginPage`, `AllowAnonymous`.
  final pulumi.Input<String?>? unauthenticatedClientAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            AppFlexConsumptionAuthSettingsActiveDirectory,
            Map<String, dynamic>
          >(activeDirectory, (value) => value.toMap()),
      'additionalLoginParameters': ?additionalLoginParameters,
      'allowedExternalRedirectUrls': ?allowedExternalRedirectUrls,
      'defaultProvider': ?defaultProvider,
      'enabled': enabled,
      'facebook':
          ?pulumi.Input.mapOptionalInputValue<
            AppFlexConsumptionAuthSettingsFacebook,
            Map<String, dynamic>
          >(facebook, (value) => value.toMap()),
      'github':
          ?pulumi.Input.mapOptionalInputValue<
            AppFlexConsumptionAuthSettingsGithub,
            Map<String, dynamic>
          >(github, (value) => value.toMap()),
      'google':
          ?pulumi.Input.mapOptionalInputValue<
            AppFlexConsumptionAuthSettingsGoogle,
            Map<String, dynamic>
          >(google, (value) => value.toMap()),
      'issuer': ?issuer,
      'microsoft':
          ?pulumi.Input.mapOptionalInputValue<
            AppFlexConsumptionAuthSettingsMicrosoft,
            Map<String, dynamic>
          >(microsoft, (value) => value.toMap()),
      'runtimeVersion': ?runtimeVersion,
      'tokenRefreshExtensionHours': ?tokenRefreshExtensionHours,
      'tokenStoreEnabled': ?tokenStoreEnabled,
      'twitter':
          ?pulumi.Input.mapOptionalInputValue<
            AppFlexConsumptionAuthSettingsTwitter,
            Map<String, dynamic>
          >(twitter, (value) => value.toMap()),
      'unauthenticatedClientAction': ?unauthenticatedClientAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectory: pulumi.decodeOptionalObjectInput(
        map['activeDirectory'],
        AppFlexConsumptionAuthSettingsActiveDirectory.fromMap,
      ),
      additionalLoginParameters: pulumi.decodeOptionalInput(
        map['additionalLoginParameters'],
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
        AppFlexConsumptionAuthSettingsFacebook.fromMap,
      ),
      github: pulumi.decodeOptionalObjectInput(
        map['github'],
        AppFlexConsumptionAuthSettingsGithub.fromMap,
      ),
      google: pulumi.decodeOptionalObjectInput(
        map['google'],
        AppFlexConsumptionAuthSettingsGoogle.fromMap,
      ),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      microsoft: pulumi.decodeOptionalObjectInput(
        map['microsoft'],
        AppFlexConsumptionAuthSettingsMicrosoft.fromMap,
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
        AppFlexConsumptionAuthSettingsTwitter.fromMap,
      ),
      unauthenticatedClientAction: pulumi.decodeOptionalInput(
        map['unauthenticatedClientAction'],
        pulumi.decodeString,
      ),
    );
  }
}
