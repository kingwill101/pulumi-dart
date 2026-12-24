// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// LocalCopy defines how a remote file should be copied to and from the VM.
class const LocalCopyResponse({
  /// The name of the disk where this parameter is located. Can be the name of one of the disks specified in the Resources field, or "boot", which represents the Docker instance's boot disk and has a mount point of `/`.
  required final pulumi.Input<String> disk,

  /// The path within the user's docker container where this input should be localized to and from, relative to the specified disk's mount point. For example: file.txt,
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disk': disk, 'path': path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disk: pulumi.decodeInput(map['disk'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
