// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_error.dart';

/// {@template pulumi_apimanagement_authorization_args_doc}
/// The set of arguments for Authorization.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_authorization_args_doc}
class const AuthorizationArgs({
  /// Identifier of the authorization.
  final pulumi.Input<String?>? authorizationId,

  /// Identifier of the authorization provider.
  required final pulumi.Input<String> authorizationProviderId,

  /// Authorization type options
  final pulumi.Input<dynamic>? authorizationType,

  /// Authorization error details.
  final pulumi.Input<AuthorizationError?>? error,

  /// OAuth2 grant type options
  final pulumi.Input<dynamic>? oAuth2GrantType,

  /// Authorization parameters
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Status of the Authorization
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationId': ?authorizationId,
      'authorizationProviderId': authorizationProviderId,
      'authorizationType': ?authorizationType,
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorizationError,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'oAuth2GrantType': ?oAuth2GrantType,
      'parameters': ?parameters,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationId: pulumi.decodeOptionalInput(
        map['authorizationId'],
        pulumi.decodeString,
      ),
      authorizationProviderId: pulumi.decodeInput(
        map['authorizationProviderId'],
        pulumi.decodeString,
      ),
      authorizationType: pulumi.decodeOptionalInput(
        map['authorizationType'],
        (value) => value,
      ),
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        AuthorizationError.fromMap,
      ),
      oAuth2GrantType: pulumi.decodeOptionalInput(
        map['oAuth2GrantType'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
