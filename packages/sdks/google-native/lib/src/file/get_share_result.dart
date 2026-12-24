// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nfs_export_options_response_file_v1beta1.dart';

/// Result data returned by getShare.
class const GetShareResult({
  /// Immutable. Full name of the Cloud Filestore Backup resource that this Share is restored from, in the format of projects/{project_id}/locations/{location_id}/backups/{backup_id}. Empty, if the Share is created from scratch and not restored from a backup.
  final String? backup,

  /// File share capacity in gigabytes (GB). Filestore defines 1 GB as 1024^3 bytes. Must be greater than 0.
  final String? capacityGb,

  /// The time when the share was created.
  final String? createTime,

  /// A description of the share with 2048 characters or less. Requests with longer descriptions will be rejected.
  final String? description,

  /// Resource labels to represent user provided metadata.
  final Map<String, String>? labels,

  /// The mount name of the share. Must be 63 characters or less and consist of uppercase or lowercase letters, numbers, and underscores.
  final String? mountName,

  /// The resource name of the share, in the format `projects/{project_id}/locations/{location_id}/instances/{instance_id}/shares/{share_id}`.
  final String? name,

  /// Nfs Export Options. There is a limit of 10 export options per file share.
  final List<NfsExportOptionsResponseFileV1beta1>? nfsExportOptions,

  /// The share state.
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backup': ?backup,
      'capacityGb': ?capacityGb,
      'createTime': ?createTime,
      'description': ?description,
      'labels': ?labels,
      'mountName': ?mountName,
      'name': ?name,
      'nfsExportOptions': ?switch (nfsExportOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NfsExportOptionsResponseFileV1beta1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backup: pulumi.decodeOptional(map['backup'], pulumi.decodeString),
      capacityGb: pulumi.decodeOptional(map['capacityGb'], pulumi.decodeString),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mountName: pulumi.decodeOptional(map['mountName'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nfsExportOptions: pulumi.decodeOptional(
        map['nfsExportOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          NfsExportOptionsResponseFileV1beta1.fromMap,
        ),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
