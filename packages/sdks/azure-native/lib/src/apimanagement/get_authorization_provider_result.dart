// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_provider_oauth2_settings_response.dart';

/// Result data returned by getAuthorizationProvider.
class const GetAuthorizationProviderResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Authorization Provider name. Must be 1 to 300 characters long.
  final String? displayName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Identity provider name. Must be 1 to 300 characters long.
  final String? identityProvider,

  /// The name of the resource
  final String? name,

  /// OAuth2 settings
  final AuthorizationProviderOAuth2SettingsResponse? oauth2,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'displayName': ?displayName,
      'id': ?id,
      'identityProvider': ?identityProvider,
      'name': ?name,
      'oauth2': ?oauth2?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityProvider: pulumi.decodeOptional(
        map['identityProvider'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      oauth2: pulumi.decodeNullableObject(
        map['oauth2'],
        AuthorizationProviderOAuth2SettingsResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
