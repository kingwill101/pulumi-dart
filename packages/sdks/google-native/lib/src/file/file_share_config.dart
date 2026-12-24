// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nfs_export_options.dart';

/// File share configuration for the instance.
class const FileShareConfig({
  /// File share capacity in gigabytes (GB). Filestore defines 1 GB as 1024^3 bytes.
  final pulumi.Input<String?>? capacityGb,

  /// The name of the file share (must be 16 characters or less).
  final pulumi.Input<String?>? name,

  /// Nfs Export Options. There is a limit of 10 export options per file share.
  final pulumi.Input<List<NfsExportOptions>?>? nfsExportOptions,

  /// The resource name of the backup, in the format `projects/{project_number}/locations/{location_id}/backups/{backup_id}`, that this file share has been restored from.
  final pulumi.Input<String?>? sourceBackup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityGb': ?capacityGb,
      'name': ?name,
      'nfsExportOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<NfsExportOptions>,
            List<Map<String, dynamic>>
          >(
            nfsExportOptions,
            (value) =>
                pulumi.Input.encodeList<NfsExportOptions, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sourceBackup': ?sourceBackup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityGb: pulumi.decodeOptionalInput(
        map['capacityGb'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nfsExportOptions: pulumi.decodeOptionalInput(
        map['nfsExportOptions'],
        (value) => pulumi.decodeObjectList(value, NfsExportOptions.fromMap),
      ),
      sourceBackup: pulumi.decodeOptionalInput(
        map['sourceBackup'],
        pulumi.decodeString,
      ),
    );
  }
}
