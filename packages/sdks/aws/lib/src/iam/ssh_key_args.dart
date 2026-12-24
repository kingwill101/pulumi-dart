// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_ssh_key_ssh_key_args_doc}
/// The set of arguments for SshKey.
/// {@endtemplate}
/// {@macro pulumi_iam_ssh_key_ssh_key_args_doc}
class const SshKeyArgs({
  /// Specifies the public key encoding format to use in the response. To retrieve the public key in ssh-rsa format, use `SSH`. To retrieve the public key in PEM format, use `PEM`.
  required final pulumi.Input<String> encoding,

  /// The SSH public key. The public key must be encoded in ssh-rsa format or PEM format.
  required final pulumi.Input<String> publicKey,

  /// The status to assign to the SSH public key. Active means the key can be used for authentication with an AWS CodeCommit repository. Inactive means the key cannot be used. Default is `active`.
  final pulumi.Input<String?>? status,

  /// The name of the IAM user to associate the SSH public key with.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encoding': encoding,
      'publicKey': publicKey,
      'status': ?status,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encoding: pulumi.decodeInput(map['encoding'], pulumi.decodeString),
      publicKey: pulumi.decodeInput(map['publicKey'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
