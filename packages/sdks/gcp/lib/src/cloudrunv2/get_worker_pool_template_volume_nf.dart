// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkerPoolTemplateVolumeNf({
  /// Path that is exported by the NFS server.
  required final pulumi.Input<String> path,

  /// If true, mount the NFS volume as read only
  required final pulumi.Input<bool> readOnly,

  /// Hostname or IP address of the NFS server
  required final pulumi.Input<String> server,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path': path,
      'readOnly': readOnly,
      'server': server,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      readOnly: pulumi.decodeInput(map['readOnly'], pulumi.decodeBool),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
    );
  }
}
