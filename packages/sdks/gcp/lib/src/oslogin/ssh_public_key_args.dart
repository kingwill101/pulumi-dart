// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oslogin_ssh_public_key_ssh_public_key_args_doc}
/// The set of arguments for SshPublicKey.
/// {@endtemplate}
/// {@macro pulumi_oslogin_ssh_public_key_ssh_public_key_args_doc}
class const SshPublicKeyArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An expiration time in microseconds since epoch.
  final pulumi.Input<String?>? expirationTimeUsec,

  /// Public key text in SSH format, defined by RFC4253 section 6.6.
  required final pulumi.Input<String> key,

  /// The project ID of the Google Cloud Platform project.
  final pulumi.Input<String?>? project,

  /// The user email.
  required final pulumi.Input<String> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'expirationTimeUsec': ?expirationTimeUsec,
      'key': key,
      'project': ?project,
      'user': user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      expirationTimeUsec: pulumi.decodeOptionalInput(
        map['expirationTimeUsec'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      user: pulumi.decodeInput(map['user'], pulumi.decodeString),
    );
  }
}
