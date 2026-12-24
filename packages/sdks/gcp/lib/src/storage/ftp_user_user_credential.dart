// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FtpUserUserCredential({
  /// The name of the credential.
  final pulumi.Input<String?>? credentialName,

  /// The type of the credential.
  final pulumi.Input<String?>? credentialType,

  /// The SSH public key body. A file either absolute or relative path should be provided which contains the ssh public key using file() interpolation in Terraform, not recommended to have key as a literal string in config.
  final pulumi.Input<String?>? sshPublicKeyBody,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialName': ?credentialName,
      'credentialType': ?credentialType,
      'sshPublicKeyBody': ?sshPublicKeyBody,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialName: pulumi.decodeOptionalInput(
        map['credentialName'],
        pulumi.decodeString,
      ),
      credentialType: pulumi.decodeOptionalInput(
        map['credentialType'],
        pulumi.decodeString,
      ),
      sshPublicKeyBody: pulumi.decodeOptionalInput(
        map['sshPublicKeyBody'],
        pulumi.decodeString,
      ),
    );
  }
}
