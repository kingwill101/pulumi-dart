// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_export_policy_response.dart';
import 'elastic_mount_target_properties_response.dart';
import 'elastic_smb_properties_response.dart';
import 'elastic_volume_data_protection_properties_response.dart';

/// Elastic Volume properties
class const ElasticVolumePropertiesResponse({
  /// Current availability status of the resource.
  required final pulumi.Input<String> availabilityStatus,

  /// Resource identifier used to identify the Elastic Backup.
  final pulumi.Input<String?>? backupResourceId,

  /// Data protection configuration option for the volume, including snapshot policies and backup.
  final pulumi.Input<ElasticVolumeDataProtectionPropertiesResponse?>?
  dataProtection,

  /// Set of export policy rules
  final pulumi.Input<ElasticExportPolicyResponse?>? exportPolicy,

  /// A unique file path for the volume. Used when creating mount targets. This needs to be unique within the elastic capacity pool.
  required final pulumi.Input<String> filePath,

  /// List of mount targets that can be used to mount this volume
  required final pulumi.Input<List<ElasticMountTargetPropertiesResponse>>
  mountTargets,

  /// Set of support protocol types for the elastic volume
  required final pulumi.Input<List<String>> protocolTypes,

  /// Azure lifecycle management.
  required final pulumi.Input<String> provisioningState,

  /// The current state of the restoration process.
  required final pulumi.Input<String> restorationState,

  /// Maximum size allowed for a volume in bytes. Valid values are in the range 1GiB to 16TiB. Values expressed in bytes as multiples of 1 GiB.
  required final pulumi.Input<double> size,

  /// SMB Properties
  final pulumi.Input<ElasticSmbPropertiesResponse?>? smbProperties,

  /// Controls the visibility of the volume's read-only snapshot directory, which provides access to each of the volume's snapshots.
  final pulumi.Input<String?>? snapshotDirectoryVisibility,

  /// Resource identifier used to identify the Elastic Snapshot.
  final pulumi.Input<String?>? snapshotResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityStatus': availabilityStatus,
      'backupResourceId': ?backupResourceId,
      'dataProtection':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticVolumeDataProtectionPropertiesResponse,
            Map<String, dynamic>
          >(dataProtection, (value) => value.toMap()),
      'exportPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticExportPolicyResponse,
            Map<String, dynamic>
          >(exportPolicy, (value) => value.toMap()),
      'filePath': filePath,
      'mountTargets':
          pulumi.Input.mapInputValue<
            List<ElasticMountTargetPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            mountTargets,
            (value) =>
                pulumi.Input.encodeList<
                  ElasticMountTargetPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protocolTypes': protocolTypes,
      'provisioningState': provisioningState,
      'restorationState': restorationState,
      'size': size,
      'smbProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticSmbPropertiesResponse,
            Map<String, dynamic>
          >(smbProperties, (value) => value.toMap()),
      'snapshotDirectoryVisibility': ?snapshotDirectoryVisibility,
      'snapshotResourceId': ?snapshotResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityStatus: pulumi.decodeInput(
        map['availabilityStatus'],
        pulumi.decodeString,
      ),
      backupResourceId: pulumi.decodeOptionalInput(
        map['backupResourceId'],
        pulumi.decodeString,
      ),
      dataProtection: pulumi.decodeOptionalObjectInput(
        map['dataProtection'],
        ElasticVolumeDataProtectionPropertiesResponse.fromMap,
      ),
      exportPolicy: pulumi.decodeOptionalObjectInput(
        map['exportPolicy'],
        ElasticExportPolicyResponse.fromMap,
      ),
      filePath: pulumi.decodeInput(map['filePath'], pulumi.decodeString),
      mountTargets: pulumi.decodeInput(
        map['mountTargets'],
        (value) => pulumi.decodeObjectList(
          value,
          ElasticMountTargetPropertiesResponse.fromMap,
        ),
      ),
      protocolTypes: pulumi.decodeInput(
        map['protocolTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      restorationState: pulumi.decodeInput(
        map['restorationState'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeInput(map['size'], pulumi.decodeNumber),
      smbProperties: pulumi.decodeOptionalObjectInput(
        map['smbProperties'],
        ElasticSmbPropertiesResponse.fromMap,
      ),
      snapshotDirectoryVisibility: pulumi.decodeOptionalInput(
        map['snapshotDirectoryVisibility'],
        pulumi.decodeString,
      ),
      snapshotResourceId: pulumi.decodeOptionalInput(
        map['snapshotResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
