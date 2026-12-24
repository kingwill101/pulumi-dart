// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gce_regional_persistent_disk_response.dart';

/// A directory to persist across workstation sessions.
class const PersistentDirectoryResponse({
  /// A PersistentDirectory backed by a Compute Engine persistent disk.
  required final pulumi.Input<GceRegionalPersistentDiskResponse> gcePd,

  /// Optional. Location of this directory in the running workstation.
  required final pulumi.Input<String> mountPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcePd':
          pulumi.Input.mapInputValue<
            GceRegionalPersistentDiskResponse,
            Map<String, dynamic>
          >(gcePd, (value) => value.toMap()),
      'mountPath': mountPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcePd: pulumi.decodeObjectInput(
        map['gcePd'],
        GceRegionalPersistentDiskResponse.fromMap,
      ),
      mountPath: pulumi.decodeInput(map['mountPath'], pulumi.decodeString),
    );
  }
}
