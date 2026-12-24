// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gce_regional_persistent_disk_workstations_v1beta.dart';

/// A directory to persist across workstation sessions.
class const PersistentDirectoryWorkstationsV1beta({
  /// A PersistentDirectory backed by a Compute Engine persistent disk.
  final pulumi.Input<GceRegionalPersistentDiskWorkstationsV1beta?>? gcePd,

  /// Optional. Location of this directory in the running workstation.
  final pulumi.Input<String?>? mountPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcePd':
          ?pulumi.Input.mapOptionalInputValue<
            GceRegionalPersistentDiskWorkstationsV1beta,
            Map<String, dynamic>
          >(gcePd, (value) => value.toMap()),
      'mountPath': ?mountPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcePd: pulumi.decodeOptionalObjectInput(
        map['gcePd'],
        GceRegionalPersistentDiskWorkstationsV1beta.fromMap,
      ),
      mountPath: pulumi.decodeOptionalInput(
        map['mountPath'],
        pulumi.decodeString,
      ),
    );
  }
}
