// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_linux_web_app_auth_setting_active_directory.dart';
import 'get_linux_web_app_auth_setting_facebook.dart';
import 'get_linux_web_app_auth_setting_github.dart';
import 'get_linux_web_app_auth_setting_google.dart';
import 'get_linux_web_app_auth_setting_microsoft.dart';
import 'get_linux_web_app_auth_setting_twitter.dart';

class const GetLinuxWebAppAuthSetting({
  /// A `activeDirectory` block as defined above.
  required final pulumi.Input<List<GetLinuxWebAppAuthSettingActiveDirectory>>
  activeDirectories,

  /// A `additionalLoginParameters` block as defined above.
  required final pulumi.Input<Map<String, String>> additionalLoginParameters,

  /// External URLs that can be redirected to as part of logging in or logging out of the app.
  required final pulumi.Input<List<String>> allowedExternalRedirectUrls,

  /// The Default Authentication Provider used when more than one Authentication Provider is configured and the `unauthenticatedAction` is set to `RedirectToLoginPage`.
  required final pulumi.Input<String> defaultProvider,

  /// Is the Backup enabled?
  required final pulumi.Input<bool> enabled,

  /// A `facebook` block as defined below.
  required final pulumi.Input<List<GetLinuxWebAppAuthSettingFacebook>>
  facebooks,

  /// A `github` block as defined below.
  required final pulumi.Input<List<GetLinuxWebAppAuthSettingGithub>> githubs,

  /// A `google` block as defined below.
  required final pulumi.Input<List<GetLinuxWebAppAuthSettingGoogle>> googles,

  /// The OpenID Connect Issuer URI that represents the entity which issues access tokens for this Linux Web App.
  required final pulumi.Input<String> issuer,

  /// A `microsoft` block as defined below.
  required final pulumi.Input<List<GetLinuxWebAppAuthSettingMicrosoft>>
  microsofts,

  /// The Runtime Version of the Authentication and Authorisation feature of this App.
  required final pulumi.Input<String> runtimeVersion,

  /// The number of hours after session token expiration that a session token can be used to call the token refresh API.
  required final pulumi.Input<double> tokenRefreshExtensionHours,

  /// Is the Token Store configuration Enabled.
  required final pulumi.Input<bool> tokenStoreEnabled,

  /// A `twitter` block as defined below.
  required final pulumi.Input<List<GetLinuxWebAppAuthSettingTwitter>> twitters,

  /// The action to take when an unauthenticated client attempts to access the app.
  required final pulumi.Input<String> unauthenticatedClientAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectories':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppAuthSettingActiveDirectory>,
            List<Map<String, dynamic>>
          >(
            activeDirectories,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppAuthSettingActiveDirectory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'additionalLoginParameters': additionalLoginParameters,
      'allowedExternalRedirectUrls': allowedExternalRedirectUrls,
      'defaultProvider': defaultProvider,
      'enabled': enabled,
      'facebooks':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppAuthSettingFacebook>,
            List<Map<String, dynamic>>
          >(
            facebooks,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppAuthSettingFacebook,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'githubs':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppAuthSettingGithub>,
            List<Map<String, dynamic>>
          >(
            githubs,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppAuthSettingGithub,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'googles':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppAuthSettingGoogle>,
            List<Map<String, dynamic>>
          >(
            googles,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppAuthSettingGoogle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'issuer': issuer,
      'microsofts':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppAuthSettingMicrosoft>,
            List<Map<String, dynamic>>
          >(
            microsofts,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppAuthSettingMicrosoft,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'runtimeVersion': runtimeVersion,
      'tokenRefreshExtensionHours': tokenRefreshExtensionHours,
      'tokenStoreEnabled': tokenStoreEnabled,
      'twitters':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppAuthSettingTwitter>,
            List<Map<String, dynamic>>
          >(
            twitters,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppAuthSettingTwitter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'unauthenticatedClientAction': unauthenticatedClientAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectories: pulumi.decodeInput(
        map['activeDirectories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppAuthSettingActiveDirectory.fromMap,
        ),
      ),
      additionalLoginParameters: pulumi.decodeInput(
        map['additionalLoginParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      allowedExternalRedirectUrls: pulumi.decodeInput(
        map['allowedExternalRedirectUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultProvider: pulumi.decodeInput(
        map['defaultProvider'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      facebooks: pulumi.decodeInput(
        map['facebooks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppAuthSettingFacebook.fromMap,
        ),
      ),
      githubs: pulumi.decodeInput(
        map['githubs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppAuthSettingGithub.fromMap,
        ),
      ),
      googles: pulumi.decodeInput(
        map['googles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppAuthSettingGoogle.fromMap,
        ),
      ),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      microsofts: pulumi.decodeInput(
        map['microsofts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppAuthSettingMicrosoft.fromMap,
        ),
      ),
      runtimeVersion: pulumi.decodeInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
      tokenRefreshExtensionHours: pulumi.decodeInput(
        map['tokenRefreshExtensionHours'],
        pulumi.decodeNumber,
      ),
      tokenStoreEnabled: pulumi.decodeInput(
        map['tokenStoreEnabled'],
        pulumi.decodeBool,
      ),
      twitters: pulumi.decodeInput(
        map['twitters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppAuthSettingTwitter.fromMap,
        ),
      ),
      unauthenticatedClientAction: pulumi.decodeInput(
        map['unauthenticatedClientAction'],
        pulumi.decodeString,
      ),
    );
  }
}
