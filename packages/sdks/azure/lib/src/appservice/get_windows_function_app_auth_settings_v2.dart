// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_windows_function_app_auth_settings_v2_active_directory_v2.dart';
import 'get_windows_function_app_auth_settings_v2_apple_v2.dart';
import 'get_windows_function_app_auth_settings_v2_azure_static_web_app_v2.dart';
import 'get_windows_function_app_auth_settings_v2_custom_oidc_v2.dart';
import 'get_windows_function_app_auth_settings_v2_facebook_v2.dart';
import 'get_windows_function_app_auth_settings_v2_github_v2.dart';
import 'get_windows_function_app_auth_settings_v2_google_v2.dart';
import 'get_windows_function_app_auth_settings_v2_login.dart';
import 'get_windows_function_app_auth_settings_v2_microsoft_v2.dart';
import 'get_windows_function_app_auth_settings_v2_twitter_v2.dart';

class const GetWindowsFunctionAppAuthSettingsV2({
  /// An `activeDirectoryV2` block as defined below.
  required final pulumi.Input<
    List<GetWindowsFunctionAppAuthSettingsV2ActiveDirectoryV2>
  >
  activeDirectoryV2s,

  /// An `appleV2` block as defined below.
  required final pulumi.Input<List<GetWindowsFunctionAppAuthSettingsV2AppleV2>>
  appleV2s,

  /// Are the AuthV2 Settings enabled.
  required final pulumi.Input<bool> authEnabled,

  /// An `azureStaticWebAppV2` block as defined below.
  required final pulumi.Input<
    List<GetWindowsFunctionAppAuthSettingsV2AzureStaticWebAppV2>
  >
  azureStaticWebAppV2s,

  /// The path to the App Auth settings.
  required final pulumi.Input<String> configFilePath,

  /// Zero or more `customOidcV2` blocks as defined below.
  required final pulumi.Input<
    List<GetWindowsFunctionAppAuthSettingsV2CustomOidcV2>
  >
  customOidcV2s,

  /// The Default Authentication Provider used when more than one Authentication Provider is configured and the `unauthenticatedAction` is set to `RedirectToLoginPage`.
  required final pulumi.Input<String> defaultProvider,

  /// The paths which should be excluded from the `unauthenticatedAction` when it is set to `RedirectToLoginPage`.
  required final pulumi.Input<List<String>> excludedPaths,

  /// A `facebookV2` block as defined below.
  required final pulumi.Input<
    List<GetWindowsFunctionAppAuthSettingsV2FacebookV2>
  >
  facebookV2s,

  /// The convention used to determine the url of the request made.
  required final pulumi.Input<String> forwardProxyConvention,

  /// The name of the custom header containing the host of the request.
  required final pulumi.Input<String> forwardProxyCustomHostHeaderName,

  /// The name of the custom header containing the scheme of the request.
  required final pulumi.Input<String> forwardProxyCustomSchemeHeaderName,

  /// A `githubV2` block as defined below.
  required final pulumi.Input<List<GetWindowsFunctionAppAuthSettingsV2GithubV2>>
  githubV2s,

  /// A `googleV2` block as defined below.
  required final pulumi.Input<List<GetWindowsFunctionAppAuthSettingsV2GoogleV2>>
  googleV2s,

  /// The prefix that should precede all the authentication and authorisation paths.
  required final pulumi.Input<String> httpRouteApiPrefix,

  /// A `login` block as defined below.
  required final pulumi.Input<List<GetWindowsFunctionAppAuthSettingsV2Login>>
  logins,

  /// A `microsoftV2` block as defined below.
  required final pulumi.Input<
    List<GetWindowsFunctionAppAuthSettingsV2MicrosoftV2>
  >
  microsoftV2s,

  /// Is the authentication flow used for all requests.
  required final pulumi.Input<bool> requireAuthentication,

  /// Is HTTPS required on connections?
  required final pulumi.Input<bool> requireHttps,

  /// The Runtime Version of the Authentication and Authorisation feature of this App.
  required final pulumi.Input<String> runtimeVersion,

  /// A `twitterV2` block as defined below.
  required final pulumi.Input<
    List<GetWindowsFunctionAppAuthSettingsV2TwitterV2>
  >
  twitterV2s,

  /// The action to take for requests made without authentication.
  required final pulumi.Input<String> unauthenticatedAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryV2s':
          pulumi.Input.mapInputValue<
            List<GetWindowsFunctionAppAuthSettingsV2ActiveDirectoryV2>,
            List<Map<String, dynamic>>
          >(
            activeDirectoryV2s,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsFunctionAppAuthSettingsV2ActiveDirectoryV2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'appleV2s':
          pulumi.Input.mapInputValue<
            List<GetWindowsFunctionAppAuthSettingsV2AppleV2>,
            List<Map<String, dynamic>>
          >(
            appleV2s,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsFunctionAppAuthSettingsV2AppleV2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authEnabled': authEnabled,
      'azureStaticWebAppV2s':
          pulumi.Input.mapInputValue<
            List<GetWindowsFunctionAppAuthSettingsV2AzureStaticWebAppV2>,
            List<Map<String, dynamic>>
          >(
            azureStaticWebAppV2s,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsFunctionAppAuthSettingsV2AzureStaticWebAppV2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configFilePath': configFilePath,
      'customOidcV2s':
          pulumi.Input.mapInputValue<
            List<GetWindowsFunctionAppAuthSettingsV2CustomOidcV2>,
            List<Map<String, dynamic>>
          >(
            customOidcV2s,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsFunctionAppAuthSettingsV2CustomOidcV2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultProvider': defaultProvider,
      'excludedPaths': excludedPaths,
      'facebookV2s':
          pulumi.Input.mapInputValue<
            List<GetWindowsFunctionAppAuthSettingsV2FacebookV2>,
            List<Map<String, dynamic>>
          >(
            facebookV2s,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsFunctionAppAuthSettingsV2FacebookV2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'forwardProxyConvention': forwardProxyConvention,
      'forwardProxyCustomHostHeaderName': forwardProxyCustomHostHeaderName,
      'forwardProxyCustomSchemeHeaderName': forwardProxyCustomSchemeHeaderName,
      'githubV2s':
          pulumi.Input.mapInputValue<
            List<GetWindowsFunctionAppAuthSettingsV2GithubV2>,
            List<Map<String, dynamic>>
          >(
            githubV2s,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsFunctionAppAuthSettingsV2GithubV2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'googleV2s':
          pulumi.Input.mapInputValue<
            List<GetWindowsFunctionAppAuthSettingsV2GoogleV2>,
            List<Map<String, dynamic>>
          >(
            googleV2s,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsFunctionAppAuthSettingsV2GoogleV2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'httpRouteApiPrefix': httpRouteApiPrefix,
      'logins':
          pulumi.Input.mapInputValue<
            List<GetWindowsFunctionAppAuthSettingsV2Login>,
            List<Map<String, dynamic>>
          >(
            logins,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsFunctionAppAuthSettingsV2Login,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'microsoftV2s':
          pulumi.Input.mapInputValue<
            List<GetWindowsFunctionAppAuthSettingsV2MicrosoftV2>,
            List<Map<String, dynamic>>
          >(
            microsoftV2s,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsFunctionAppAuthSettingsV2MicrosoftV2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requireAuthentication': requireAuthentication,
      'requireHttps': requireHttps,
      'runtimeVersion': runtimeVersion,
      'twitterV2s':
          pulumi.Input.mapInputValue<
            List<GetWindowsFunctionAppAuthSettingsV2TwitterV2>,
            List<Map<String, dynamic>>
          >(
            twitterV2s,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsFunctionAppAuthSettingsV2TwitterV2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'unauthenticatedAction': unauthenticatedAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryV2s: pulumi.decodeInput(
        map['activeDirectoryV2s'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsFunctionAppAuthSettingsV2ActiveDirectoryV2.fromMap,
        ),
      ),
      appleV2s: pulumi.decodeInput(
        map['appleV2s'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsFunctionAppAuthSettingsV2AppleV2.fromMap,
        ),
      ),
      authEnabled: pulumi.decodeInput(map['authEnabled'], pulumi.decodeBool),
      azureStaticWebAppV2s: pulumi.decodeInput(
        map['azureStaticWebAppV2s'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsFunctionAppAuthSettingsV2AzureStaticWebAppV2.fromMap,
        ),
      ),
      configFilePath: pulumi.decodeInput(
        map['configFilePath'],
        pulumi.decodeString,
      ),
      customOidcV2s: pulumi.decodeInput(
        map['customOidcV2s'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsFunctionAppAuthSettingsV2CustomOidcV2.fromMap,
        ),
      ),
      defaultProvider: pulumi.decodeInput(
        map['defaultProvider'],
        pulumi.decodeString,
      ),
      excludedPaths: pulumi.decodeInput(
        map['excludedPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      facebookV2s: pulumi.decodeInput(
        map['facebookV2s'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsFunctionAppAuthSettingsV2FacebookV2.fromMap,
        ),
      ),
      forwardProxyConvention: pulumi.decodeInput(
        map['forwardProxyConvention'],
        pulumi.decodeString,
      ),
      forwardProxyCustomHostHeaderName: pulumi.decodeInput(
        map['forwardProxyCustomHostHeaderName'],
        pulumi.decodeString,
      ),
      forwardProxyCustomSchemeHeaderName: pulumi.decodeInput(
        map['forwardProxyCustomSchemeHeaderName'],
        pulumi.decodeString,
      ),
      githubV2s: pulumi.decodeInput(
        map['githubV2s'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsFunctionAppAuthSettingsV2GithubV2.fromMap,
        ),
      ),
      googleV2s: pulumi.decodeInput(
        map['googleV2s'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsFunctionAppAuthSettingsV2GoogleV2.fromMap,
        ),
      ),
      httpRouteApiPrefix: pulumi.decodeInput(
        map['httpRouteApiPrefix'],
        pulumi.decodeString,
      ),
      logins: pulumi.decodeInput(
        map['logins'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsFunctionAppAuthSettingsV2Login.fromMap,
        ),
      ),
      microsoftV2s: pulumi.decodeInput(
        map['microsoftV2s'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsFunctionAppAuthSettingsV2MicrosoftV2.fromMap,
        ),
      ),
      requireAuthentication: pulumi.decodeInput(
        map['requireAuthentication'],
        pulumi.decodeBool,
      ),
      requireHttps: pulumi.decodeInput(map['requireHttps'], pulumi.decodeBool),
      runtimeVersion: pulumi.decodeInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
      twitterV2s: pulumi.decodeInput(
        map['twitterV2s'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsFunctionAppAuthSettingsV2TwitterV2.fromMap,
        ),
      ),
      unauthenticatedAction: pulumi.decodeInput(
        map['unauthenticatedAction'],
        pulumi.decodeString,
      ),
    );
  }
}
