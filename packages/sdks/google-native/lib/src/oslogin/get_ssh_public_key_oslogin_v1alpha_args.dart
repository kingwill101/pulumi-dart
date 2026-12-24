// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oslogin_v1alpha_get_ssh_public_key_oslogin_v1alpha_args_doc}
/// Arguments for getSshPublicKey.
/// {@endtemplate}
/// {@macro pulumi_oslogin_v1alpha_get_ssh_public_key_oslogin_v1alpha_args_doc}
class const GetSshPublicKeyOsloginV1alphaArgs({
  required final pulumi.Input<String> sshPublicKeyId,
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sshPublicKeyId': sshPublicKeyId,
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sshPublicKeyId: pulumi.decodeInput(
        map['sshPublicKeyId'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
