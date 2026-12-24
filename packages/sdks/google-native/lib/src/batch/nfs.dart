// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents an NFS volume.
class const NFS({
  /// Remote source path exported from the NFS, e.g., "/share".
  final pulumi.Input<String?>? remotePath,

  /// The IP address of the NFS.
  final pulumi.Input<String?>? server,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'remotePath': ?remotePath, 'server': ?server};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      remotePath: pulumi.decodeOptionalInput(
        map['remotePath'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeOptionalInput(map['server'], pulumi.decodeString),
    );
  }
}
