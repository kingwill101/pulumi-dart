// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents an NFS volume.
class const NFSResponse({
  /// Remote source path exported from the NFS, e.g., "/share".
  required final pulumi.Input<String> remotePath,

  /// The IP address of the NFS.
  required final pulumi.Input<String> server,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'remotePath': remotePath, 'server': server};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      remotePath: pulumi.decodeInput(map['remotePath'], pulumi.decodeString),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
    );
  }
}
