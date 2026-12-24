// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_export_policy.dart';
import 'elastic_smb_properties.dart';
import 'elastic_volume_data_protection_properties.dart';

/// Elastic Volume properties
class const ElasticVolumeProperties({
  /// Resource identifier used to identify the Elastic Backup.
  final pulumi.Input<String?>? backupResourceId,

  /// Data protection configuration option for the volume, including snapshot policies and backup.
  final pulumi.Input<ElasticVolumeDataProtectionProperties?>? dataProtection,

  /// Set of export policy rules
  final pulumi.Input<ElasticExportPolicy?>? exportPolicy,

  /// A unique file path for the volume. Used when creating mount targets. This needs to be unique within the elastic capacity pool.
  required final pulumi.Input<String> filePath,

  /// Set of support protocol types for the elastic volume
  required final pulumi.Input<List<dynamic>> protocolTypes,

  /// Maximum size allowed for a volume in bytes. Valid values are in the range 1GiB to 16TiB. Values expressed in bytes as multiples of 1 GiB.
  required final pulumi.Input<double> size,

  /// SMB Properties
  final pulumi.Input<ElasticSmbProperties?>? smbProperties,

  /// Controls the visibility of the volume's read-only snapshot directory, which provides access to each of the volume's snapshots.
  final pulumi.Input<dynamic>? snapshotDirectoryVisibility,

  /// Resource identifier used to identify the Elastic Snapshot.
  final pulumi.Input<String?>? snapshotResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupResourceId': ?backupResourceId,
      'dataProtection':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticVolumeDataProtectionProperties,
            Map<String, dynamic>
          >(dataProtection, (value) => value.toMap()),
      'exportPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticExportPolicy,
            Map<String, dynamic>
          >(exportPolicy, (value) => value.toMap()),
      'filePath': filePath,
      'protocolTypes': protocolTypes,
      'size': size,
      'smbProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticSmbProperties,
            Map<String, dynamic>
          >(smbProperties, (value) => value.toMap()),
      'snapshotDirectoryVisibility': ?snapshotDirectoryVisibility,
      'snapshotResourceId': ?snapshotResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupResourceId: pulumi.decodeOptionalInput(
        map['backupResourceId'],
        pulumi.decodeString,
      ),
      dataProtection: pulumi.decodeOptionalObjectInput(
        map['dataProtection'],
        ElasticVolumeDataProtectionProperties.fromMap,
      ),
      exportPolicy: pulumi.decodeOptionalObjectInput(
        map['exportPolicy'],
        ElasticExportPolicy.fromMap,
      ),
      filePath: pulumi.decodeInput(map['filePath'], pulumi.decodeString),
      protocolTypes: pulumi.decodeInput(
        map['protocolTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      size: pulumi.decodeInput(map['size'], pulumi.decodeNumber),
      smbProperties: pulumi.decodeOptionalObjectInput(
        map['smbProperties'],
        ElasticSmbProperties.fromMap,
      ),
      snapshotDirectoryVisibility: pulumi.decodeOptionalInput(
        map['snapshotDirectoryVisibility'],
        (value) => value,
      ),
      snapshotResourceId: pulumi.decodeOptionalInput(
        map['snapshotResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
