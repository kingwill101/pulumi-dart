// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nfs_export_options_response_file_v1beta1.dart';

/// File share configuration for the instance.
class const FileShareConfigResponseFileV1beta1({
  /// File share capacity in gigabytes (GB). Filestore defines 1 GB as 1024^3 bytes.
  required final pulumi.Input<String> capacityGb,

  /// The name of the file share (must be 32 characters or less for Enterprise and High Scale SSD tiers and 16 characters or less for all other tiers).
  required final pulumi.Input<String> name,

  /// Nfs Export Options. There is a limit of 10 export options per file share.
  required final pulumi.Input<List<NfsExportOptionsResponseFileV1beta1>>
  nfsExportOptions,

  /// The resource name of the backup, in the format `projects/{project_id}/locations/{location_id}/backups/{backup_id}`, that this file share has been restored from.
  required final pulumi.Input<String> sourceBackup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityGb': capacityGb,
      'name': name,
      'nfsExportOptions':
          pulumi.Input.mapInputValue<
            List<NfsExportOptionsResponseFileV1beta1>,
            List<Map<String, dynamic>>
          >(
            nfsExportOptions,
            (value) =>
                pulumi.Input.encodeList<
                  NfsExportOptionsResponseFileV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceBackup': sourceBackup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityGb: pulumi.decodeInput(map['capacityGb'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nfsExportOptions: pulumi.decodeInput(
        map['nfsExportOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          NfsExportOptionsResponseFileV1beta1.fromMap,
        ),
      ),
      sourceBackup: pulumi.decodeInput(
        map['sourceBackup'],
        pulumi.decodeString,
      ),
    );
  }
}
