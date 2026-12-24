// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_replication_destination_volume_parameters.dart';
import 'volume_replication_hybrid_peering_detail.dart';
import 'volume_replication_hybrid_replication_user_command.dart';
import 'volume_replication_transfer_stat.dart';

/// Input properties used for looking up and filtering VolumeReplication resources.
class const VolumeReplicationState({
  /// Create time of the active directory. A timestamp in RFC3339 UTC "Zulu" format. Examples: "2023-06-22T09:13:01.617Z".
  final pulumi.Input<String?>? createTime,

  /// A destination volume is created as part of replication creation. The destination volume will not became
  /// under Terraform management unless you import it manually. If you delete the replication, this volume
  /// will remain.
  /// Setting this parameter to true will delete the *current* destination volume when destroying the
  /// replication. If you reversed the replication direction, this will be your former source volume!
  /// For production use, it is recommended to keep this parameter false to avoid accidental volume
  /// deletion. Handle with care. Default is false.
  final pulumi.Input<bool?>? deleteDestinationVolume,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An description of this resource.
  final pulumi.Input<String?>? description,

  /// Full resource name of destination volume with format: `projects/{{project}}/locations/{{location}}/volumes/{{volumeId}}`
  final pulumi.Input<String?>? destinationVolume,

  /// Destination volume parameters.
  /// Structure is documented below.
  final pulumi.Input<VolumeReplicationDestinationVolumeParameters?>?
  destinationVolumeParameters,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Only replications with mirror_state=MIRRORED can be stopped. A replication in mirror_state=TRANSFERRING
  /// currently receives an update and stopping the update might be undesirable. Set this parameter to true
  /// to stop anyway. All data transferred to the destination will be discarded and content of destination
  /// volume will remain at the state of the last successful update. Default is false.
  final pulumi.Input<bool?>? forceStopping,

  /// Condition of the relationship. Can be one of the following:
  /// - true: The replication relationship is healthy. It has not missed the most recent scheduled transfer.
  /// - false: The replication relationship is not healthy. It has missed the most recent scheduled transfer.
  final pulumi.Input<bool?>? healthy,

  /// HybridPeeringDetails contains details about the hybrid peering.
  /// Structure is documented below.
  final pulumi.Input<List<VolumeReplicationHybridPeeringDetail>?>?
  hybridPeeringDetails,

  /// Hybrid replication type.
  final pulumi.Input<String?>? hybridReplicationType,

  /// Copy pastable snapmirror commands to be executed on onprem cluster by the customer.
  /// Structure is documented below.
  final pulumi.Input<List<VolumeReplicationHybridReplicationUserCommand>?>?
  hybridReplicationUserCommands,

  /// Labels as key value pairs. Example: `{ "owner": "Bob", "department": "finance", "purpose": "testing" }`
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of region for this resource. The resource needs to be created in the region of the destination volume.
  final pulumi.Input<String?>? location,

  /// Indicates the state of the mirror between source and destination volumes. Depending on the amount of data
  /// in your source volume, PREPARING phase can take hours or days. mirrorState = MIRRORED indicates your baseline
  /// transfer ended and destination volume became accessible read-only. TRANSFERRING means a MIRRORED volume
  /// currently receives an update. Updated every 5 minutes.
  final pulumi.Input<String?>? mirrorState,

  /// The name of the replication. Needs to be unique per location.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Set to false to stop/break the mirror. Stopping the mirror makes the destination volume read-write
  /// and act independently from the source volume.
  /// Set to true to enable/resume the mirror. WARNING: Resuming a mirror overwrites any changes
  /// done to the destination volume with the content of the source volume.
  final pulumi.Input<bool?>? replicationEnabled,

  /// Specifies the replication interval.
  /// Possible values are: `EVERY_10_MINUTES`, `HOURLY`, `DAILY`.
  final pulumi.Input<String?>? replicationSchedule,

  /// Reverting a replication can swap source and destination volume roles. This field indicates if the `location` hosts
  /// the source or destination volume. For resume and revert and resume operations it is critical to understand
  /// which volume is the source volume, since it will overwrite changes done to the destination volume.
  final pulumi.Input<String?>? role,

  /// Full resource name of source volume with format: `projects/{{project}}/locations/{{location}}/volumes/{{volumeId}}`
  final pulumi.Input<String?>? sourceVolume,

  /// Indicates the state of replication resource. State of the mirror itself is indicated in mirrorState.
  final pulumi.Input<String?>? state,

  /// State details of the replication resource.
  final pulumi.Input<String?>? stateDetails,

  /// Replication transfer statistics. All statistics are updated every 5 minutes.
  /// Structure is documented below.
  final pulumi.Input<List<VolumeReplicationTransferStat>?>? transferStats,

  /// The name of the existing source volume.
  final pulumi.Input<String?>? volumeName,

  /// Replication resource state is independent of mirror_state. With enough data, it can take many hours
  /// for mirrorState to reach MIRRORED. If you want Terraform to wait for the mirror to finish on
  /// create/stop/resume operations, set this parameter to true. Default is false.
  final pulumi.Input<bool?>? waitForMirror,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deleteDestinationVolume': ?deleteDestinationVolume,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'destinationVolume': ?destinationVolume,
      'destinationVolumeParameters':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeReplicationDestinationVolumeParameters,
            Map<String, dynamic>
          >(destinationVolumeParameters, (value) => value.toMap()),
      'effectiveLabels': ?effectiveLabels,
      'forceStopping': ?forceStopping,
      'healthy': ?healthy,
      'hybridPeeringDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeReplicationHybridPeeringDetail>,
            List<Map<String, dynamic>>
          >(
            hybridPeeringDetails,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeReplicationHybridPeeringDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hybridReplicationType': ?hybridReplicationType,
      'hybridReplicationUserCommands':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeReplicationHybridReplicationUserCommand>,
            List<Map<String, dynamic>>
          >(
            hybridReplicationUserCommands,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeReplicationHybridReplicationUserCommand,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': ?labels,
      'location': ?location,
      'mirrorState': ?mirrorState,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'replicationEnabled': ?replicationEnabled,
      'replicationSchedule': ?replicationSchedule,
      'role': ?role,
      'sourceVolume': ?sourceVolume,
      'state': ?state,
      'stateDetails': ?stateDetails,
      'transferStats':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeReplicationTransferStat>,
            List<Map<String, dynamic>>
          >(
            transferStats,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeReplicationTransferStat,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'volumeName': ?volumeName,
      'waitForMirror': ?waitForMirror,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deleteDestinationVolume: pulumi.decodeOptionalInput(
        map['deleteDestinationVolume'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationVolume: pulumi.decodeOptionalInput(
        map['destinationVolume'],
        pulumi.decodeString,
      ),
      destinationVolumeParameters: pulumi.decodeOptionalObjectInput(
        map['destinationVolumeParameters'],
        VolumeReplicationDestinationVolumeParameters.fromMap,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      forceStopping: pulumi.decodeOptionalInput(
        map['forceStopping'],
        pulumi.decodeBool,
      ),
      healthy: pulumi.decodeOptionalInput(map['healthy'], pulumi.decodeBool),
      hybridPeeringDetails: pulumi.decodeOptionalInput(
        map['hybridPeeringDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          VolumeReplicationHybridPeeringDetail.fromMap,
        ),
      ),
      hybridReplicationType: pulumi.decodeOptionalInput(
        map['hybridReplicationType'],
        pulumi.decodeString,
      ),
      hybridReplicationUserCommands: pulumi.decodeOptionalInput(
        map['hybridReplicationUserCommands'],
        (value) => pulumi.decodeObjectList(
          value,
          VolumeReplicationHybridReplicationUserCommand.fromMap,
        ),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mirrorState: pulumi.decodeOptionalInput(
        map['mirrorState'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      replicationEnabled: pulumi.decodeOptionalInput(
        map['replicationEnabled'],
        pulumi.decodeBool,
      ),
      replicationSchedule: pulumi.decodeOptionalInput(
        map['replicationSchedule'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      sourceVolume: pulumi.decodeOptionalInput(
        map['sourceVolume'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      stateDetails: pulumi.decodeOptionalInput(
        map['stateDetails'],
        pulumi.decodeString,
      ),
      transferStats: pulumi.decodeOptionalInput(
        map['transferStats'],
        (value) => pulumi.decodeObjectList(
          value,
          VolumeReplicationTransferStat.fromMap,
        ),
      ),
      volumeName: pulumi.decodeOptionalInput(
        map['volumeName'],
        pulumi.decodeString,
      ),
      waitForMirror: pulumi.decodeOptionalInput(
        map['waitForMirror'],
        pulumi.decodeBool,
      ),
    );
  }
}
