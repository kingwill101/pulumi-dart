// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_function_app_slot_auth_settings_v2_active_directory_v2.dart';
import 'windows_function_app_slot_auth_settings_v2_apple_v2.dart';
import 'windows_function_app_slot_auth_settings_v2_azure_static_web_app_v2.dart';
import 'windows_function_app_slot_auth_settings_v2_custom_oidc_v2.dart';
import 'windows_function_app_slot_auth_settings_v2_facebook_v2.dart';
import 'windows_function_app_slot_auth_settings_v2_github_v2.dart';
import 'windows_function_app_slot_auth_settings_v2_google_v2.dart';
import 'windows_function_app_slot_auth_settings_v2_login.dart';
import 'windows_function_app_slot_auth_settings_v2_microsoft_v2.dart';
import 'windows_function_app_slot_auth_settings_v2_twitter_v2.dart';

class const WindowsFunctionAppSlotAuthSettingsV2({
  /// An `activeDirectoryV2` block as defined below.
  final pulumi.Input<WindowsFunctionAppSlotAuthSettingsV2ActiveDirectoryV2?>?
  activeDirectoryV2,

  /// An `appleV2` block as defined below.
  final pulumi.Input<WindowsFunctionAppSlotAuthSettingsV2AppleV2?>? appleV2,

  /// Should the AuthV2 Settings be enabled. Defaults to `false`.
  final pulumi.Input<bool?>? authEnabled,

  /// An `azureStaticWebAppV2` block as defined below.
  final pulumi.Input<WindowsFunctionAppSlotAuthSettingsV2AzureStaticWebAppV2?>?
  azureStaticWebAppV2,

  /// The path to the App Auth settings.
  ///
  /// &gt; **Note:** Relative Paths are evaluated from the Site Root directory.
  final pulumi.Input<String?>? configFilePath,

  /// Zero or more `customOidcV2` blocks as defined below.
  final pulumi.Input<List<WindowsFunctionAppSlotAuthSettingsV2CustomOidcV2>?>?
  customOidcV2s,

  /// The Default Authentication Provider to use when the `unauthenticatedAction` is set to `RedirectToLoginPage`. Possible values include: `apple`, `azureactivedirectory`, `facebook`, `github`, `google`, `twitter` and the `name` of your `customOidcV2` provider.
  ///
  /// &gt; **Note:** Whilst any value will be accepted by the API for `defaultProvider`, it can leave the app in an unusable state if this value does not correspond to the name of a known provider (either built-in value, or customOidc name) as it is used to build the auth endpoint URI.
  final pulumi.Input<String?>? defaultProvider,

  /// The paths which should be excluded from the `unauthenticatedAction` when it is set to `RedirectToLoginPage`.
  ///
  /// &gt; **Note:** This list should be used instead of setting `WEBSITE_WARMUP_PATH` in `appSettings` as it takes priority.
  final pulumi.Input<List<String>?>? excludedPaths,

  /// A `facebookV2` block as defined below.
  final pulumi.Input<WindowsFunctionAppSlotAuthSettingsV2FacebookV2?>?
  facebookV2,

  /// The convention used to determine the url of the request made. Possible values include `NoProxy`, `Standard`, `Custom`. Defaults to `NoProxy`.
  final pulumi.Input<String?>? forwardProxyConvention,

  /// The name of the custom header containing the host of the request.
  final pulumi.Input<String?>? forwardProxyCustomHostHeaderName,

  /// The name of the custom header containing the scheme of the request.
  final pulumi.Input<String?>? forwardProxyCustomSchemeHeaderName,

  /// A `githubV2` block as defined below.
  final pulumi.Input<WindowsFunctionAppSlotAuthSettingsV2GithubV2?>? githubV2,

  /// A `googleV2` block as defined below.
  final pulumi.Input<WindowsFunctionAppSlotAuthSettingsV2GoogleV2?>? googleV2,

  /// The prefix that should precede all the authentication and authorisation paths. Defaults to `/.auth`.
  final pulumi.Input<String?>? httpRouteApiPrefix,

  /// A `login` block as defined below.
  required final pulumi.Input<WindowsFunctionAppSlotAuthSettingsV2Login> login,

  /// A `microsoftV2` block as defined below.
  final pulumi.Input<WindowsFunctionAppSlotAuthSettingsV2MicrosoftV2?>?
  microsoftV2,

  /// Should the authentication flow be used for all requests.
  final pulumi.Input<bool?>? requireAuthentication,

  /// Should HTTPS be required on connections? Defaults to `true`.
  final pulumi.Input<bool?>? requireHttps,

  /// The Runtime Version of the Authentication and Authorisation feature of this App. Defaults to `~1`.
  final pulumi.Input<String?>? runtimeVersion,

  /// A `twitterV2` block as defined below.
  final pulumi.Input<WindowsFunctionAppSlotAuthSettingsV2TwitterV2?>? twitterV2,

  /// The action to take for requests made without authentication. Possible values include `RedirectToLoginPage`, `AllowAnonymous`, `Return401`, and `Return403`. Defaults to `RedirectToLoginPage`.
  final pulumi.Input<String?>? unauthenticatedAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryV2':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsFunctionAppSlotAuthSettingsV2ActiveDirectoryV2,
            Map<String, dynamic>
          >(activeDirectoryV2, (value) => value.toMap()),
      'appleV2':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsFunctionAppSlotAuthSettingsV2AppleV2,
            Map<String, dynamic>
          >(appleV2, (value) => value.toMap()),
      'authEnabled': ?authEnabled,
      'azureStaticWebAppV2':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsFunctionAppSlotAuthSettingsV2AzureStaticWebAppV2,
            Map<String, dynamic>
          >(azureStaticWebAppV2, (value) => value.toMap()),
      'configFilePath': ?configFilePath,
      'customOidcV2s':
          ?pulumi.Input.mapOptionalInputValue<
            List<WindowsFunctionAppSlotAuthSettingsV2CustomOidcV2>,
            List<Map<String, dynamic>>
          >(
            customOidcV2s,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsFunctionAppSlotAuthSettingsV2CustomOidcV2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultProvider': ?defaultProvider,
      'excludedPaths': ?excludedPaths,
      'facebookV2':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsFunctionAppSlotAuthSettingsV2FacebookV2,
            Map<String, dynamic>
          >(facebookV2, (value) => value.toMap()),
      'forwardProxyConvention': ?forwardProxyConvention,
      'forwardProxyCustomHostHeaderName': ?forwardProxyCustomHostHeaderName,
      'forwardProxyCustomSchemeHeaderName': ?forwardProxyCustomSchemeHeaderName,
      'githubV2':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsFunctionAppSlotAuthSettingsV2GithubV2,
            Map<String, dynamic>
          >(githubV2, (value) => value.toMap()),
      'googleV2':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsFunctionAppSlotAuthSettingsV2GoogleV2,
            Map<String, dynamic>
          >(googleV2, (value) => value.toMap()),
      'httpRouteApiPrefix': ?httpRouteApiPrefix,
      'login':
          pulumi.Input.mapInputValue<
            WindowsFunctionAppSlotAuthSettingsV2Login,
            Map<String, dynamic>
          >(login, (value) => value.toMap()),
      'microsoftV2':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsFunctionAppSlotAuthSettingsV2MicrosoftV2,
            Map<String, dynamic>
          >(microsoftV2, (value) => value.toMap()),
      'requireAuthentication': ?requireAuthentication,
      'requireHttps': ?requireHttps,
      'runtimeVersion': ?runtimeVersion,
      'twitterV2':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsFunctionAppSlotAuthSettingsV2TwitterV2,
            Map<String, dynamic>
          >(twitterV2, (value) => value.toMap()),
      'unauthenticatedAction': ?unauthenticatedAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryV2: pulumi.decodeOptionalObjectInput(
        map['activeDirectoryV2'],
        WindowsFunctionAppSlotAuthSettingsV2ActiveDirectoryV2.fromMap,
      ),
      appleV2: pulumi.decodeOptionalObjectInput(
        map['appleV2'],
        WindowsFunctionAppSlotAuthSettingsV2AppleV2.fromMap,
      ),
      authEnabled: pulumi.decodeOptionalInput(
        map['authEnabled'],
        pulumi.decodeBool,
      ),
      azureStaticWebAppV2: pulumi.decodeOptionalObjectInput(
        map['azureStaticWebAppV2'],
        WindowsFunctionAppSlotAuthSettingsV2AzureStaticWebAppV2.fromMap,
      ),
      configFilePath: pulumi.decodeOptionalInput(
        map['configFilePath'],
        pulumi.decodeString,
      ),
      customOidcV2s: pulumi.decodeOptionalInput(
        map['customOidcV2s'],
        (value) => pulumi.decodeObjectList(
          value,
          WindowsFunctionAppSlotAuthSettingsV2CustomOidcV2.fromMap,
        ),
      ),
      defaultProvider: pulumi.decodeOptionalInput(
        map['defaultProvider'],
        pulumi.decodeString,
      ),
      excludedPaths: pulumi.decodeOptionalInput(
        map['excludedPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      facebookV2: pulumi.decodeOptionalObjectInput(
        map['facebookV2'],
        WindowsFunctionAppSlotAuthSettingsV2FacebookV2.fromMap,
      ),
      forwardProxyConvention: pulumi.decodeOptionalInput(
        map['forwardProxyConvention'],
        pulumi.decodeString,
      ),
      forwardProxyCustomHostHeaderName: pulumi.decodeOptionalInput(
        map['forwardProxyCustomHostHeaderName'],
        pulumi.decodeString,
      ),
      forwardProxyCustomSchemeHeaderName: pulumi.decodeOptionalInput(
        map['forwardProxyCustomSchemeHeaderName'],
        pulumi.decodeString,
      ),
      githubV2: pulumi.decodeOptionalObjectInput(
        map['githubV2'],
        WindowsFunctionAppSlotAuthSettingsV2GithubV2.fromMap,
      ),
      googleV2: pulumi.decodeOptionalObjectInput(
        map['googleV2'],
        WindowsFunctionAppSlotAuthSettingsV2GoogleV2.fromMap,
      ),
      httpRouteApiPrefix: pulumi.decodeOptionalInput(
        map['httpRouteApiPrefix'],
        pulumi.decodeString,
      ),
      login: pulumi.decodeObjectInput(
        map['login'],
        WindowsFunctionAppSlotAuthSettingsV2Login.fromMap,
      ),
      microsoftV2: pulumi.decodeOptionalObjectInput(
        map['microsoftV2'],
        WindowsFunctionAppSlotAuthSettingsV2MicrosoftV2.fromMap,
      ),
      requireAuthentication: pulumi.decodeOptionalInput(
        map['requireAuthentication'],
        pulumi.decodeBool,
      ),
      requireHttps: pulumi.decodeOptionalInput(
        map['requireHttps'],
        pulumi.decodeBool,
      ),
      runtimeVersion: pulumi.decodeOptionalInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
      twitterV2: pulumi.decodeOptionalObjectInput(
        map['twitterV2'],
        WindowsFunctionAppSlotAuthSettingsV2TwitterV2.fromMap,
      ),
      unauthenticatedAction: pulumi.decodeOptionalInput(
        map['unauthenticatedAction'],
        pulumi.decodeString,
      ),
    );
  }
}
