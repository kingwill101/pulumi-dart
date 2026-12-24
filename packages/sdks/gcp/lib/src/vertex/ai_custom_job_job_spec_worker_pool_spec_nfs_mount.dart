// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiCustomJobJobSpecWorkerPoolSpecNfsMount({
  /// Destination mount path. The path must be absolute.
  required final pulumi.Input<String> mountPoint,

  /// Source path exported from NFS database.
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
