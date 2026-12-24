// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_credential_set_authentication_credentials.dart';
import 'registry_credential_set_identity.dart';

/// Input properties used for looking up and filtering RegistryCredentialSet resources.
class const RegistryCredentialSetState({
  /// A `authenticationCredentials` block as defined below.
  final pulumi.Input<RegistryCredentialSetAuthenticationCredentials?>?
  authenticationCredentials,

  /// The ID of the Container Registry. Changing this forces a new Container Registry Credential Set to be created.
  final pulumi.Input<String?>? containerRegistryId,

  /// An `identity` block as defined below.
  final pulumi.Input<RegistryCredentialSetIdentity?>? identity,

  /// The login server for the Credential Set. Changing this forces a new Container Registry Credential Set to be created.
  final pulumi.Input<String?>? loginServer,

  /// The name which should be used for this Container Registry Credential Set. Changing this forces a new Container Registry Credential Set to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryCredentialSetAuthenticationCredentials,
            Map<String, dynamic>
          >(authenticationCredentials, (value) => value.toMap()),
      'containerRegistryId': ?containerRegistryId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryCredentialSetIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'loginServer': ?loginServer,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationCredentials: pulumi.decodeOptionalObjectInput(
        map['authenticationCredentials'],
        RegistryCredentialSetAuthenticationCredentials.fromMap,
      ),
      containerRegistryId: pulumi.decodeOptionalInput(
        map['containerRegistryId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        RegistryCredentialSetIdentity.fromMap,
      ),
      loginServer: pulumi.decodeOptionalInput(
        map['loginServer'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
