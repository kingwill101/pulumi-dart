// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'token_credentials_properties.dart';

/// {@template pulumi_containerregistry_token_args_doc}
/// The set of arguments for Token.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_token_args_doc}
class const TokenArgs({
  /// The credentials that can be used for authenticating the token.
  final pulumi.Input<TokenCredentialsProperties?>? credentials,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource ID of the scope map to which the token will be associated with.
  final pulumi.Input<String?>? scopeMapId,

  /// The status of the token example enabled or disabled.
  final pulumi.Input<dynamic>? status,

  /// The name of the token.
  final pulumi.Input<String?>? tokenName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            TokenCredentialsProperties,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'scopeMapId': ?scopeMapId,
      'status': ?status,
      'tokenName': ?tokenName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        TokenCredentialsProperties.fromMap,
      ),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scopeMapId: pulumi.decodeOptionalInput(
        map['scopeMapId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      tokenName: pulumi.decodeOptionalInput(
        map['tokenName'],
        pulumi.decodeString,
      ),
    );
  }
}
