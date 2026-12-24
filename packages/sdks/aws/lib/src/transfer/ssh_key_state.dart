// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SshKey resources.
class const SshKeyState({
  /// Public key portion of an SSH key pair.
  final pulumi.Input<String?>? body,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Server ID of the Transfer Server (e.g., `s-12345678`)
  final pulumi.Input<String?>? serverId,

  /// ID of the SSH public key.
  final pulumi.Input<String?>? sshKeyId,

  /// Name of the user account that is assigned to one or more servers.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body': ?body,
      'region': ?region,
      'serverId': ?serverId,
      'sshKeyId': ?sshKeyId,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serverId: pulumi.decodeOptionalInput(
        map['serverId'],
        pulumi.decodeString,
      ),
      sshKeyId: pulumi.decodeOptionalInput(
        map['sshKeyId'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
