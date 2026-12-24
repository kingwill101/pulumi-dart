// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_get_jwtauthenticator_args_doc}
/// Arguments for getJWTAuthenticator.
/// {@endtemplate}
/// {@macro pulumi_containerservice_get_jwtauthenticator_args_doc}
class const GetJWTAuthenticatorArgs({
  /// The name of the JWT authenticator.
  required final pulumi.Input<String> jwtAuthenticatorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the managed cluster resource.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jwtAuthenticatorName': jwtAuthenticatorName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jwtAuthenticatorName: pulumi.decodeInput(
        map['jwtAuthenticatorName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
