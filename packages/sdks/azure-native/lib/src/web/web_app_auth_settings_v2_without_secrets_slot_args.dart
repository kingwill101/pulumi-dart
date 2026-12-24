// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_platform.dart';
import 'global_validation.dart';
import 'http_settings.dart';
import 'identity_providers_v1.dart';
import 'login.dart';

/// {@template pulumi_web_web_app_auth_settings_v2_without_secrets_slot_args_doc}
/// The set of arguments for WebAppAuthSettingsV2WithoutSecretsSlot.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_auth_settings_v2_without_secrets_slot_args_doc}
class const WebAppAuthSettingsV2WithoutSecretsSlotArgs({
  /// The configuration settings that determines the validation flow of users using App Service Authentication/Authorization.
  final pulumi.Input<GlobalValidation?>? globalValidation,

  /// The configuration settings of the HTTP requests for authentication and authorization requests made against App Service Authentication/Authorization.
  final pulumi.Input<HttpSettings?>? httpSettings,

  /// The configuration settings of each of the identity providers used to configure App Service Authentication/Authorization.
  final pulumi.Input<IdentityProvidersV1?>? identityProviders,

  /// Kind of resource. If the resource is an app, you can refer to https://github.com/Azure/app-service-linux-docs/blob/master/Things_You_Should_Know/kind_property.md#app-service-resource-kind-reference for details supported values for kind.
  final pulumi.Input<String?>? kind,

  /// The configuration settings of the login flow of users using App Service Authentication/Authorization.
  final pulumi.Input<Login?>? login,

  /// Name of the app.
  required final pulumi.Input<String> name,

  /// The configuration settings of the platform of App Service Authentication/Authorization.
  final pulumi.Input<AuthPlatform?>? platform,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the deployment slot. If a slot is not specified, the API will get the settings for the production slot.
  required final pulumi.Input<String> slot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
            IdentityProvidersV1,
            Map<String, dynamic>
          >(identityProviders, (value) => value.toMap()),
      'kind': ?kind,
      'login': ?pulumi.Input.mapOptionalInputValue<Login, Map<String, dynamic>>(
        login,
        (value) => value.toMap(),
      ),
      'name': name,
      'platform':
          ?pulumi.Input.mapOptionalInputValue<
            AuthPlatform,
            Map<String, dynamic>
          >(platform, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'slot': slot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
        IdentityProvidersV1.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      login: pulumi.decodeOptionalObjectInput(map['login'], Login.fromMap),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      platform: pulumi.decodeOptionalObjectInput(
        map['platform'],
        AuthPlatform.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
    );
  }
}
