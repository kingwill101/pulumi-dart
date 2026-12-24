// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oslogin_v1alpha_ssh_public_key_oslogin_v1alpha_args_doc}
/// The set of arguments for SshPublicKey.
/// {@endtemplate}
/// {@macro pulumi_oslogin_v1alpha_ssh_public_key_oslogin_v1alpha_args_doc}
class const SshPublicKeyOsloginV1alphaArgs({
  /// An expiration time in microseconds since epoch.
  final pulumi.Input<String?>? expirationTimeUsec,

  /// Public key text in SSH format, defined by RFC4253 section 6.6.
  final pulumi.Input<String?>? key,
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationTimeUsec': ?expirationTimeUsec,
      'key': ?key,
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationTimeUsec: pulumi.decodeOptionalInput(
        map['expirationTimeUsec'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
