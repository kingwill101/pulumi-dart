// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workstation_config_ephemeral_directory_gce_pd.dart';

class const WorkstationConfigEphemeralDirectory({
  /// An EphemeralDirectory backed by a Compute Engine persistent disk.
  /// Structure is documented below.
  final pulumi.Input<WorkstationConfigEphemeralDirectoryGcePd?>? gcePd,

  /// Location of this directory in the running workstation.
  final pulumi.Input<String?>? mountPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcePd':
          ?pulumi.Input.mapOptionalInputValue<
            WorkstationConfigEphemeralDirectoryGcePd,
            Map<String, dynamic>
          >(gcePd, (value) => value.toMap()),
      'mountPath': ?mountPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcePd: pulumi.decodeOptionalObjectInput(
        map['gcePd'],
        WorkstationConfigEphemeralDirectoryGcePd.fromMap,
      ),
      mountPath: pulumi.decodeOptionalInput(
        map['mountPath'],
        pulumi.decodeString,
      ),
    );
  }
}
