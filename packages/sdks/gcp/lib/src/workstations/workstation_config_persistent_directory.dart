// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workstation_config_persistent_directory_gce_hd.dart';
import 'workstation_config_persistent_directory_gce_pd.dart';

class const WorkstationConfigPersistentDirectory({
  /// A directory to persist across workstation sessions, backed by a Compute Engine Hyperdisk Balanced High Availability disk.
  /// Structure is documented below.
  final pulumi.Input<WorkstationConfigPersistentDirectoryGceHd?>? gceHd,

  /// A directory to persist across workstation sessions, backed by a Compute Engine regional persistent disk. Can only be updated if not empty during creation.
  /// Structure is documented below.
  final pulumi.Input<WorkstationConfigPersistentDirectoryGcePd?>? gcePd,

  /// Location of this directory in the running workstation.
  final pulumi.Input<String?>? mountPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gceHd':
          ?pulumi.Input.mapOptionalInputValue<
            WorkstationConfigPersistentDirectoryGceHd,
            Map<String, dynamic>
          >(gceHd, (value) => value.toMap()),
      'gcePd':
          ?pulumi.Input.mapOptionalInputValue<
            WorkstationConfigPersistentDirectoryGcePd,
            Map<String, dynamic>
          >(gcePd, (value) => value.toMap()),
      'mountPath': ?mountPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gceHd: pulumi.decodeOptionalObjectInput(
        map['gceHd'],
        WorkstationConfigPersistentDirectoryGceHd.fromMap,
      ),
      gcePd: pulumi.decodeOptionalObjectInput(
        map['gcePd'],
        WorkstationConfigPersistentDirectoryGcePd.fromMap,
      ),
      mountPath: pulumi.decodeOptionalInput(
        map['mountPath'],
        pulumi.decodeString,
      ),
    );
  }
}
