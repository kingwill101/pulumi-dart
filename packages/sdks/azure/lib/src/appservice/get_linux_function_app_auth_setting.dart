// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_linux_function_app_auth_setting_active_directory.dart';
import 'get_linux_function_app_auth_setting_facebook.dart';
import 'get_linux_function_app_auth_setting_github.dart';
import 'get_linux_function_app_auth_setting_google.dart';
import 'get_linux_function_app_auth_setting_microsoft.dart';
import 'get_linux_function_app_auth_setting_twitter.dart';

class const GetLinuxFunctionAppAuthSetting({
  /// An `activeDirectory` block as defined above.
  required final pulumi.Input<
    List<GetLinuxFunctionAppAuthSettingActiveDirectory>
  >
  activeDirectories,

  /// A map of login parameters sent to the OpenID Connect authorization endpoint when a user logs in.
  required final pulumi.Input<Map<String, String>> additionalLoginParameters,

  /// External URLs that can be redirected to as part of logging in or logging out of the app.
  required final pulumi.Input<List<String>> allowedExternalRedirectUrls,

  /// The Default Authentication Provider used when more than one Authentication Provider is configured and the `unauthenticatedAction` is set to `RedirectToLoginPage`.
  required final pulumi.Input<String> defaultProvider,

  /// Is this backup job enabled?
  required final pulumi.Input<bool> enabled,

  /// A `facebook` block as defined below.
  required final pulumi.Input<List<GetLinuxFunctionAppAuthSettingFacebook>>
  facebooks,

  /// A `github` block as defined below.
  required final pulumi.Input<List<GetLinuxFunctionAppAuthSettingGithub>>
  githubs,

  /// A `google` block as defined below.
  required final pulumi.Input<List<GetLinuxFunctionAppAuthSettingGoogle>>
  googles,

  /// The OpenID Connect Issuer URI that represents the entity which issues access tokens for this Linux Web App.
  required final pulumi.Input<String> issuer,

  /// A `microsoft` block as defined below.
  required final pulumi.Input<List<GetLinuxFunctionAppAuthSettingMicrosoft>>
  microsofts,

  /// The Runtime Version of the Authentication and Authorisation feature of this App.
  required final pulumi.Input<String> runtimeVersion,

  /// The number of hours after session token expiration that a session token can be used to call the token refresh API.
  required final pulumi.Input<double> tokenRefreshExtensionHours,

  /// Is the Token Store configuration Enabled.
  required final pulumi.Input<bool> tokenStoreEnabled,

  /// A `twitter` block as defined below.
  required final pulumi.Input<List<GetLinuxFunctionAppAuthSettingTwitter>>
  twitters,

  /// The action to taken when an unauthenticated client attempts to access the app.
  required final pulumi.Input<String> unauthenticatedClientAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectories':
          pulumi.Input.mapInputValue<
            List<GetLinuxFunctionAppAuthSettingActiveDirectory>,
            List<Map<String, dynamic>>
          >(
            activeDirectories,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxFunctionAppAuthSettingActiveDirectory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'additionalLoginParameters': additionalLoginParameters,
      'allowedExternalRedirectUrls': allowedExternalRedirectUrls,
      'defaultProvider': defaultProvider,
      'enabled': enabled,
      'facebooks':
          pulumi.Input.mapInputValue<
            List<GetLinuxFunctionAppAuthSettingFacebook>,
            List<Map<String, dynamic>>
          >(
            facebooks,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxFunctionAppAuthSettingFacebook,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'githubs':
          pulumi.Input.mapInputValue<
            List<GetLinuxFunctionAppAuthSettingGithub>,
            List<Map<String, dynamic>>
          >(
            githubs,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxFunctionAppAuthSettingGithub,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'googles':
          pulumi.Input.mapInputValue<
            List<GetLinuxFunctionAppAuthSettingGoogle>,
            List<Map<String, dynamic>>
          >(
            googles,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxFunctionAppAuthSettingGoogle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'issuer': issuer,
      'microsofts':
          pulumi.Input.mapInputValue<
            List<GetLinuxFunctionAppAuthSettingMicrosoft>,
            List<Map<String, dynamic>>
          >(
            microsofts,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxFunctionAppAuthSettingMicrosoft,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'runtimeVersion': runtimeVersion,
      'tokenRefreshExtensionHours': tokenRefreshExtensionHours,
      'tokenStoreEnabled': tokenStoreEnabled,
      'twitters':
          pulumi.Input.mapInputValue<
            List<GetLinuxFunctionAppAuthSettingTwitter>,
            List<Map<String, dynamic>>
          >(
            twitters,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxFunctionAppAuthSettingTwitter,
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
          GetLinuxFunctionAppAuthSettingActiveDirectory.fromMap,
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
          GetLinuxFunctionAppAuthSettingFacebook.fromMap,
        ),
      ),
      githubs: pulumi.decodeInput(
        map['githubs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxFunctionAppAuthSettingGithub.fromMap,
        ),
      ),
      googles: pulumi.decodeInput(
        map['googles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxFunctionAppAuthSettingGoogle.fromMap,
        ),
      ),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      microsofts: pulumi.decodeInput(
        map['microsofts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxFunctionAppAuthSettingMicrosoft.fromMap,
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
          GetLinuxFunctionAppAuthSettingTwitter.fromMap,
        ),
      ),
      unauthenticatedClientAction: pulumi.decodeInput(
        map['unauthenticatedClientAction'],
        pulumi.decodeString,
      ),
    );
  }
}
