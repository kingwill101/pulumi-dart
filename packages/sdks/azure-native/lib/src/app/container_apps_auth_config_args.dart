// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_platform.dart';
import 'encryption_settings.dart';
import 'global_validation.dart';
import 'http_settings.dart';
import 'identity_providers.dart';
import 'login.dart';

/// {@template pulumi_app_container_apps_auth_config_args_doc}
/// The set of arguments for ContainerAppsAuthConfig.
/// {@endtemplate}
/// {@macro pulumi_app_container_apps_auth_config_args_doc}
class const ContainerAppsAuthConfigArgs({
  /// Name of the Container App AuthConfig.
  final pulumi.Input<String?>? authConfigName,

  /// Name of the Container App.
  required final pulumi.Input<String> containerAppName,

  /// The configuration settings of the secrets references of encryption key and signing key for ContainerApp Service Authentication/Authorization.
  final pulumi.Input<EncryptionSettings?>? encryptionSettings,

  /// The configuration settings that determines the validation flow of users using  Service Authentication/Authorization.
  final pulumi.Input<GlobalValidation?>? globalValidation,

  /// The configuration settings of the HTTP requests for authentication and authorization requests made against ContainerApp Service Authentication/Authorization.
  final pulumi.Input<HttpSettings?>? httpSettings,

  /// The configuration settings of each of the identity providers used to configure ContainerApp Service Authentication/Authorization.
  final pulumi.Input<IdentityProviders?>? identityProviders,

  /// The configuration settings of the login flow of users using ContainerApp Service Authentication/Authorization.
  final pulumi.Input<Login?>? login,

  /// The configuration settings of the platform of ContainerApp Service Authentication/Authorization.
  final pulumi.Input<AuthPlatform?>? platform,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authConfigName': ?authConfigName,
      'containerAppName': containerAppName,
      'encryptionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionSettings,
            Map<String, dynamic>
          >(encryptionSettings, (value) => value.toMap()),
      'globalValidation':
          ?pulumi.Input.mapOptionalInputValue<
            GlobalValidation,
            Map<String, dynamic>
          >(globalValidation, (value) => value.toMap()),
      'httpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            HttpSettings,
            Map<String, dynamic>
          >(httpSettings, (value) => value.toMap()),
      'identityProviders':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityProviders,
            Map<String, dynamic>
          >(identityProviders, (value) => value.toMap()),
      'login': ?pulumi.Input.mapOptionalInputValue<Login, Map<String, dynamic>>(
        login,
        (value) => value.toMap(),
      ),
      'platform':
          ?pulumi.Input.mapOptionalInputValue<
            AuthPlatform,
            Map<String, dynamic>
          >(platform, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authConfigName: pulumi.decodeOptionalInput(
        map['authConfigName'],
        pulumi.decodeString,
      ),
      containerAppName: pulumi.decodeInput(
        map['containerAppName'],
        pulumi.decodeString,
      ),
      encryptionSettings: pulumi.decodeOptionalObjectInput(
        map['encryptionSettings'],
        EncryptionSettings.fromMap,
      ),
      globalValidation: pulumi.decodeOptionalObjectInput(
        map['globalValidation'],
        GlobalValidation.fromMap,
      ),
      httpSettings: pulumi.decodeOptionalObjectInput(
        map['httpSettings'],
        HttpSettings.fromMap,
      ),
      identityProviders: pulumi.decodeOptionalObjectInput(
        map['identityProviders'],
        IdentityProviders.fromMap,
      ),
      login: pulumi.decodeOptionalObjectInput(map['login'], Login.fromMap),
      platform: pulumi.decodeOptionalObjectInput(
        map['platform'],
        AuthPlatform.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
