// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssh_public_key.dart';

class const KeySetUser({
  /// The user name that will be used for access.
  required final pulumi.Input<String> azureUserName,

  /// The free-form description for this user.
  final pulumi.Input<String?>? description,

  /// The SSH public key that will be provisioned for user access. The user is expected to have the corresponding SSH private key for logging in.
  required final pulumi.Input<SshPublicKey> sshPublicKey,

  /// The user principal name (email format) used to validate this user's group membership.
  final pulumi.Input<String?>? userPrincipalName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureUserName': azureUserName,
      'description': ?description,
      'sshPublicKey':
          pulumi.Input.mapInputValue<SshPublicKey, Map<String, dynamic>>(
            sshPublicKey,
            (value) => value.toMap(),
          ),
      'userPrincipalName': ?userPrincipalName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureUserName: pulumi.decodeInput(
        map['azureUserName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      sshPublicKey: pulumi.decodeObjectInput(
        map['sshPublicKey'],
        SshPublicKey.fromMap,
      ),
      userPrincipalName: pulumi.decodeOptionalInput(
        map['userPrincipalName'],
        pulumi.decodeString,
      ),
    );
  }
}
