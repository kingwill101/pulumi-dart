// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jwtauthenticator_properties.dart';

/// {@template pulumi_containerservice_jwtauthenticator_args_doc}
/// The set of arguments for JWTAuthenticator.
/// {@endtemplate}
/// {@macro pulumi_containerservice_jwtauthenticator_args_doc}
class const JWTAuthenticatorArgs({
  /// The name of the JWT authenticator.
  final pulumi.Input<String?>? jwtAuthenticatorName,

  /// The properties of JWTAuthenticator. For details on how to configure the properties of a JWT authenticator, please refer to the Kubernetes documentation: https://kubernetes.io/docs/reference/access-authn-authz/authentication/#using-authentication-configuration. Please note that not all fields available in the Kubernetes documentation are supported by AKS. For troubleshooting, please see https://aka.ms/aks-external-issuers-docs.
  required final pulumi.Input<JWTAuthenticatorProperties> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the managed cluster resource.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jwtAuthenticatorName': ?jwtAuthenticatorName,
      'properties':
          pulumi.Input.mapInputValue<
            JWTAuthenticatorProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jwtAuthenticatorName: pulumi.decodeOptionalInput(
        map['jwtAuthenticatorName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        JWTAuthenticatorProperties.fromMap,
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
