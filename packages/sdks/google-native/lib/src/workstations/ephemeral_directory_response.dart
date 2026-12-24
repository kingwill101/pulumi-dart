// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gce_persistent_disk_response.dart';

/// An ephemeral directory which won't persist across workstation sessions. It is freshly created on every workstation start operation.
class const EphemeralDirectoryResponse({
  /// An EphemeralDirectory backed by a Compute Engine persistent disk.
  required final pulumi.Input<GcePersistentDiskResponse> gcePd,

  /// Location of this directory in the running workstation.
  required final pulumi.Input<String> mountPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcePd':
          pulumi.Input.mapInputValue<
            GcePersistentDiskResponse,
            Map<String, dynamic>
          >(gcePd, (value) => value.toMap()),
      'mountPath': mountPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcePd: pulumi.decodeObjectInput(
        map['gcePd'],
        GcePersistentDiskResponse.fromMap,
      ),
      mountPath: pulumi.decodeInput(map['mountPath'], pulumi.decodeString),
    );
  }
}
