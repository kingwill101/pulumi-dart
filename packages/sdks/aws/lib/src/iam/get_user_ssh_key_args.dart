// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_get_user_ssh_key_get_user_ssh_key_args_doc}
/// Arguments for getUserSshKey.
/// {@endtemplate}
/// {@macro pulumi_iam_get_user_ssh_key_get_user_ssh_key_args_doc}
class const GetUserSshKeyArgs({
  /// Specifies the public key encoding format to use in the response. To retrieve the public key in ssh-rsa format, use `SSH`. To retrieve the public key in PEM format, use `PEM`.
  required final pulumi.Input<String> encoding,

  /// Unique identifier for the SSH public key.
  required final pulumi.Input<String> sshPublicKeyId,

  /// Name of the IAM user associated with the SSH public key.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encoding': encoding,
      'sshPublicKeyId': sshPublicKeyId,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encoding: pulumi.decodeInput(map['encoding'], pulumi.decodeString),
      sshPublicKeyId: pulumi.decodeInput(
        map['sshPublicKeyId'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
