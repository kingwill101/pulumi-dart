// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerregistry_get_token_args_doc}
/// Arguments for getToken.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_get_token_args_doc}
class const GetTokenArgs({
  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the token.
  required final pulumi.Input<String> tokenName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'tokenName': tokenName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tokenName: pulumi.decodeInput(map['tokenName'], pulumi.decodeString),
    );
  }
}
