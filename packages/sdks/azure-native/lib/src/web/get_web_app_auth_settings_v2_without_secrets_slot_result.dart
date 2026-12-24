// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_platform_response.dart';
import 'global_validation_response.dart';
import 'http_settings_response.dart';
import 'identity_providers_response.dart';
import 'login_response.dart';
import 'system_data_response.dart';

/// Result data returned by getWebAppAuthSettingsV2WithoutSecretsSlot.
class const GetWebAppAuthSettingsV2WithoutSecretsSlotResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The configuration settings that determines the validation flow of users using App Service Authentication/Authorization.
  final GlobalValidationResponse? globalValidation,

  /// The configuration settings of the HTTP requests for authentication and authorization requests made against App Service Authentication/Authorization.
  final HttpSettingsResponse? httpSettings,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The configuration settings of each of the identity providers used to configure App Service Authentication/Authorization.
  final IdentityProvidersResponse? identityProviders,

  /// Kind of resource. If the resource is an app, you can refer to https://github.com/Azure/app-service-linux-docs/blob/master/Things_You_Should_Know/kind_property.md#app-service-resource-kind-reference for details supported values for kind.
  final String? kind,

  /// The configuration settings of the login flow of users using App Service Authentication/Authorization.
  final LoginResponse? login,

  /// The name of the resource
  final String? name,

  /// The configuration settings of the platform of App Service Authentication/Authorization.
  final AuthPlatformResponse? platform,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'globalValidation': ?globalValidation?.toMap(),
      'httpSettings': ?httpSettings?.toMap(),
      'id': ?id,
      'identityProviders': ?identityProviders?.toMap(),
      'kind': ?kind,
      'login': ?login?.toMap(),
      'name': ?name,
      'platform': ?platform?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      globalValidation: pulumi.decodeNullableObject(
        map['globalValidation'],
        GlobalValidationResponse.fromMap,
      ),
      httpSettings: pulumi.decodeNullableObject(
        map['httpSettings'],
        HttpSettingsResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityProviders: pulumi.decodeNullableObject(
        map['identityProviders'],
        IdentityProvidersResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      login: pulumi.decodeNullableObject(map['login'], LoginResponse.fromMap),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      platform: pulumi.decodeNullableObject(
        map['platform'],
        AuthPlatformResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
