// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MicrovmCheckpointSourceRegistryCredential({
  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The registry password or token. It is sent once when the checkpoint is created and is never stored in the Terraform state or plan. Write-only arguments require Terraform 1.11 or later.
  required final pulumi.Input<String> passwordWo,

  /// The registry user name.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'passwordWo': passwordWo, 'username': username};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passwordWo: pulumi.decodeInput(map['passwordWo'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
