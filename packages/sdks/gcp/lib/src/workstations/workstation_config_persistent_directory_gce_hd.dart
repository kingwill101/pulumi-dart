// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkstationConfigPersistentDirectoryGceHd({
  /// How long to wait before converting the disk into a snapshot.
  final pulumi.Input<String?>? archiveTimeout,

  /// Whether the persistent disk should be deleted when the workstation is deleted.
  /// Possible values are: `DELETE`, `RETAIN`.
  final pulumi.Input<String?>? reclaimPolicy,

  /// The GB capacity of a persistent home directory. Defaults to '200'.
  final pulumi.Input<int?>? sizeGb,

  /// Name of the snapshot to use as the source for the disk.
  final pulumi.Input<String?>? sourceSnapshot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveTimeout': ?archiveTimeout,
      'reclaimPolicy': ?reclaimPolicy,
      'sizeGb': ?sizeGb,
      'sourceSnapshot': ?sourceSnapshot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveTimeout: pulumi.decodeOptionalInput(
        map['archiveTimeout'],
        pulumi.decodeString,
      ),
      reclaimPolicy: pulumi.decodeOptionalInput(
        map['reclaimPolicy'],
        pulumi.decodeString,
      ),
      sizeGb: pulumi.decodeOptionalInput(map['sizeGb'], pulumi.decodeInt),
      sourceSnapshot: pulumi.decodeOptionalInput(
        map['sourceSnapshot'],
        pulumi.decodeString,
      ),
    );
  }
}
