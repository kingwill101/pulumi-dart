// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class MicrovmCheckpointSourceRegistryCredential {
  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The registry password or token. It is sent once when the checkpoint is created and is never stored in the Terraform state or plan. Write-only arguments require Terraform 1.11 or later.
  final pulumi.Input<String> passwordWo;
  /// The registry user name.
  final pulumi.Input<String> username;

  /// Creates a new [MicrovmCheckpointSourceRegistryCredential].
  /// [passwordWo] **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// [username] The registry user name.
  const MicrovmCheckpointSourceRegistryCredential({
    required this.passwordWo,
    required this.username,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'passwordWo': passwordWo,
      'username': username,
    };
  }

  factory MicrovmCheckpointSourceRegistryCredential.fromMap(Map<String, dynamic> map) {
    return MicrovmCheckpointSourceRegistryCredential(
      passwordWo: pulumi.Input.fromValue(map['passwordWo'] as String),
      username: pulumi.Input.fromValue(map['username'] as String),
    );
  }
}
