// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lun_range.dart';
import 'nfs_export.dart';
import 'volume_config_performance_tier.dart';
import 'volume_config_protocol.dart';
import 'volume_config_type.dart';

/// Configuration parameters for a new volume.
class const VolumeConfig({
  /// The GCP service of the storage volume. Available gcp_service are in https://cloud.google.com/bare-metal/docs/bms-planning.
  final pulumi.Input<String?>? gcpService,

  /// A transient unique identifier to identify a volume within an ProvisioningConfig request.
  final pulumi.Input<String?>? id,

  /// LUN ranges to be configured. Set only when protocol is PROTOCOL_FC.
  final pulumi.Input<List<LunRange>?>? lunRanges,

  /// Machine ids connected to this volume. Set only when protocol is PROTOCOL_FC.
  final pulumi.Input<List<String>?>? machineIds,

  /// NFS exports. Set only when protocol is PROTOCOL_NFS.
  final pulumi.Input<List<NfsExport>?>? nfsExports,

  /// Performance tier of the Volume. Default is SHARED.
  final pulumi.Input<VolumeConfigPerformanceTier?>? performanceTier,

  /// Volume protocol.
  final pulumi.Input<VolumeConfigProtocol?>? protocol,

  /// The requested size of this volume, in GB.
  final pulumi.Input<int?>? sizeGb,

  /// Whether snapshots should be enabled.
  final pulumi.Input<bool?>? snapshotsEnabled,

  /// The type of this Volume.
  final pulumi.Input<VolumeConfigType?>? type,

  /// User note field, it can be used by customers to add additional information for the BMS Ops team .
  final pulumi.Input<String?>? userNote,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcpService': ?gcpService,
      'id': ?id,
      'lunRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<LunRange>,
            List<Map<String, dynamic>>
          >(
            lunRanges,
            (value) => pulumi.Input.encodeList<LunRange, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'machineIds': ?machineIds,
      'nfsExports':
          ?pulumi.Input.mapOptionalInputValue<
            List<NfsExport>,
            List<Map<String, dynamic>>
          >(
            nfsExports,
            (value) => pulumi.Input.encodeList<NfsExport, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'performanceTier':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeConfigPerformanceTier,
            String
          >(performanceTier, (value) => value.wireValue),
      'protocol':
          ?pulumi.Input.mapOptionalInputValue<VolumeConfigProtocol, String>(
            protocol,
            (value) => value.wireValue,
          ),
      'sizeGb': ?sizeGb,
      'snapshotsEnabled': ?snapshotsEnabled,
      'type': ?pulumi.Input.mapOptionalInputValue<VolumeConfigType, String>(
        type,
        (value) => value.wireValue,
      ),
      'userNote': ?userNote,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcpService: pulumi.decodeOptionalInput(
        map['gcpService'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      lunRanges: pulumi.decodeOptionalInput(
        map['lunRanges'],
        (value) => pulumi.decodeObjectList(value, LunRange.fromMap),
      ),
      machineIds: pulumi.decodeOptionalInput(
        map['machineIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nfsExports: pulumi.decodeOptionalInput(
        map['nfsExports'],
        (value) => pulumi.decodeObjectList(value, NfsExport.fromMap),
      ),
      performanceTier: pulumi.decodeEnumOptionalInput(
        map['performanceTier'],
        VolumeConfigPerformanceTier.fromValue,
      ),
      protocol: pulumi.decodeEnumOptionalInput(
        map['protocol'],
        VolumeConfigProtocol.fromValue,
      ),
      sizeGb: pulumi.decodeOptionalInput(map['sizeGb'], pulumi.decodeInt),
      snapshotsEnabled: pulumi.decodeOptionalInput(
        map['snapshotsEnabled'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        VolumeConfigType.fromValue,
      ),
      userNote: pulumi.decodeOptionalInput(
        map['userNote'],
        pulumi.decodeString,
      ),
    );
  }
}
