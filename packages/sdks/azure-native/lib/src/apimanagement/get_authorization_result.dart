// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_error_response.dart';

/// Result data returned by getAuthorization.
class const GetAuthorizationResult({
  /// Authorization type options
  final String? authorizationType,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Authorization error details.
  final AuthorizationErrorResponse? error,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// OAuth2 grant type options
  final String? oAuth2GrantType,

  /// Authorization parameters
  final Map<String, String>? parameters,

  /// Status of the Authorization
  final String? status,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationType': ?authorizationType,
      'azureApiVersion': ?azureApiVersion,
      'error': ?error?.toMap(),
      'id': ?id,
      'name': ?name,
      'oAuth2GrantType': ?oAuth2GrantType,
      'parameters': ?parameters,
      'status': ?status,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationType: pulumi.decodeOptional(
        map['authorizationType'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeNullableObject(
        map['error'],
        AuthorizationErrorResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      oAuth2GrantType: pulumi.decodeOptional(
        map['oAuth2GrantType'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
