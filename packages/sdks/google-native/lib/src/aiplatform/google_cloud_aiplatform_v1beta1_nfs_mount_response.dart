// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a mount configuration for Network File System (NFS) to mount.
class const GoogleCloudAiplatformV1beta1NfsMountResponse({
  /// Destination mount path. The NFS will be mounted for the user under /mnt/nfs/
  required final pulumi.Input<String> mountPoint,

  /// Source path exported from NFS server. Has to start with '/', and combined with the ip address, it indicates the source mount path in the form of `server:path`
  required final pulumi.Input<String> path,

  /// IP address of the NFS server.
  required final pulumi.Input<String> server,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountPoint': mountPoint,
      'path': path,
      'server': server,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountPoint: pulumi.decodeInput(map['mountPoint'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
    );
  }
}
