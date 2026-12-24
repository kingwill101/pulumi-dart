// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lun_range_response.dart';
import 'nfs_export_response.dart';

/// Configuration parameters for a new volume.
class const VolumeConfigResponse({
  /// The GCP service of the storage volume. Available gcp_service are in https://cloud.google.com/bare-metal/docs/bms-planning.
  required final pulumi.Input<String> gcpService,

  /// LUN ranges to be configured. Set only when protocol is PROTOCOL_FC.
  required final pulumi.Input<List<LunRangeResponse>> lunRanges,

  /// Machine ids connected to this volume. Set only when protocol is PROTOCOL_FC.
  required final pulumi.Input<List<String>> machineIds,

  /// The name of the volume config.
  required final pulumi.Input<String> name,

  /// NFS exports. Set only when protocol is PROTOCOL_NFS.
  required final pulumi.Input<List<NfsExportResponse>> nfsExports,

  /// Performance tier of the Volume. Default is SHARED.
  required final pulumi.Input<String> performanceTier,

  /// Volume protocol.
  required final pulumi.Input<String> protocol,

  /// The requested size of this volume, in GB.
  required final pulumi.Input<int> sizeGb,

  /// Whether snapshots should be enabled.
  required final pulumi.Input<bool> snapshotsEnabled,

  /// The type of this Volume.
  required final pulumi.Input<String> type,

  /// User note field, it can be used by customers to add additional information for the BMS Ops team .
  required final pulumi.Input<String> userNote,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcpService': gcpService,
      'lunRanges':
          pulumi.Input.mapInputValue<
            List<LunRangeResponse>,
            List<Map<String, dynamic>>
          >(
            lunRanges,
            (value) =>
                pulumi.Input.encodeList<LunRangeResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'machineIds': machineIds,
      'name': name,
      'nfsExports':
          pulumi.Input.mapInputValue<
            List<NfsExportResponse>,
            List<Map<String, dynamic>>
          >(
            nfsExports,
            (value) =>
                pulumi.Input.encodeList<
                  NfsExportResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'performanceTier': performanceTier,
      'protocol': protocol,
      'sizeGb': sizeGb,
      'snapshotsEnabled': snapshotsEnabled,
      'type': type,
      'userNote': userNote,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcpService: pulumi.decodeInput(map['gcpService'], pulumi.decodeString),
      lunRanges: pulumi.decodeInput(
        map['lunRanges'],
        (value) => pulumi.decodeObjectList(value, LunRangeResponse.fromMap),
      ),
      machineIds: pulumi.decodeInput(
        map['machineIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nfsExports: pulumi.decodeInput(
        map['nfsExports'],
        (value) => pulumi.decodeObjectList(value, NfsExportResponse.fromMap),
      ),
      performanceTier: pulumi.decodeInput(
        map['performanceTier'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      sizeGb: pulumi.decodeInput(map['sizeGb'], pulumi.decodeInt),
      snapshotsEnabled: pulumi.decodeInput(
        map['snapshotsEnabled'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userNote: pulumi.decodeInput(map['userNote'], pulumi.decodeString),
    );
  }
}
