// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_credential.dart';
import 'identity_properties.dart';

/// {@template pulumi_containerregistry_credential_set_args_doc}
/// The set of arguments for CredentialSet.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_credential_set_args_doc}
class const CredentialSetArgs({
  /// List of authentication credentials stored for an upstream.
  /// Usually consists of a primary and an optional secondary credential.
  final pulumi.Input<List<AuthCredential>?>? authCredentials,

  /// The name of the credential set.
  final pulumi.Input<String?>? credentialSetName,

  /// Identities associated with the resource. This is used to access the KeyVault secrets.
  final pulumi.Input<IdentityProperties?>? identity,

  /// The credentials are stored for this upstream or login server.
  final pulumi.Input<String?>? loginServer,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthCredential>,
            List<Map<String, dynamic>>
          >(
            authCredentials,
            (value) =>
                pulumi.Input.encodeList<AuthCredential, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'credentialSetName': ?credentialSetName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityProperties,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'loginServer': ?loginServer,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authCredentials: pulumi.decodeOptionalInput(
        map['authCredentials'],
        (value) => pulumi.decodeObjectList(value, AuthCredential.fromMap),
      ),
      credentialSetName: pulumi.decodeOptionalInput(
        map['credentialSetName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        IdentityProperties.fromMap,
      ),
      loginServer: pulumi.decodeOptionalInput(
        map['loginServer'],
        pulumi.decodeString,
      ),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
