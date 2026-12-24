// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobTemplateTemplateVolumeNfs({
  /// Path that is exported by the NFS server.
  final pulumi.Input<String?>? path,

  /// If true, mount this volume as read-only in all mounts.
  final pulumi.Input<bool?>? readOnly,

  /// Hostname or IP address of the NFS server.
  required final pulumi.Input<String> server,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path': ?path,
      'readOnly': ?readOnly,
      'server': server,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
    );
  }
}
