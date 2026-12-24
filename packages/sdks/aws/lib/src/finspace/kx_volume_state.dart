// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kx_volume_attached_cluster.dart';
import 'kx_volume_nas1_configuration.dart';

/// Input properties used for looking up and filtering KxVolume resources.
class const KxVolumeState({
  /// ARN identifier of the KX volume.
  final pulumi.Input<String?>? arn,

  /// Clusters attached to the volume. See `attachedClusters` Block below.
  final pulumi.Input<List<KxVolumeAttachedCluster>?>? attachedClusters,

  /// Identifier of the AWS Availability Zone IDs.
  final pulumi.Input<List<String>?>? availabilityZones,

  /// Number of availability zones you want to assign per volume. Currently, FinSpace only supports `SINGLE` for volumes, which assigns one availability zone per volume.
  final pulumi.Input<String?>? azMode,

  /// Timestamp at which the volume was created in FinSpace. The value is determined as epoch time in milliseconds. For example, the value for Monday, November 1, 2021 12:00:00 PM UTC is specified as 1635768000000.
  final pulumi.Input<String?>? createdTimestamp,

  /// Description of the volume.
  final pulumi.Input<String?>? description,

  /// Unique identifier for the kdb environment, whose clusters can attach to the volume.
  final pulumi.Input<String?>? environmentId,

  /// Last timestamp at which the volume was updated in FinSpace. Value determined as epoch time in seconds. For example, the value for Monday, November 1, 2021 12:00:00 PM UTC is specified as 1635768000.
  final pulumi.Input<String?>? lastModifiedTimestamp,

  /// Unique name for the volume that you want to create.
  final pulumi.Input<String?>? name,

  /// Configuration for the Network attached storage (`NAS_1`) file system volume. This parameter is required when `volumeType` is `NAS_1`. See `nas1Configuration` Block below.
  final pulumi.Input<List<KxVolumeNas1Configuration>?>? nas1Configurations,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of volume creation. Values are `CREATING` (volume creation is in progress), `CREATE_FAILED` (volume creation has failed), `ACTIVE` (volume is active), `UPDATING` (volume is in the process of being updated), `UPDATE_FAILED` (update action failed), `UPDATED` (volume is successfully updated), `DELETING` (volume is in the process of being deleted), `DELETE_FAILED` (system failed to delete the volume), and `DELETED` (volume is successfully deleted).
  final pulumi.Input<String?>? status,

  /// Error message when a failed state occurs.
  final pulumi.Input<String?>? statusReason,

  /// Key-value pairs to label the volume. You can add up to 50 tags to a volume.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Type of file system volume. Currently, FinSpace only supports the `NAS_1` volume type. When you select the `NAS_1` volume type, you must also provide `nas1Configuration`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'attachedClusters':
          ?pulumi.Input.mapOptionalInputValue<
            List<KxVolumeAttachedCluster>,
            List<Map<String, dynamic>>
          >(
            attachedClusters,
            (value) =>
                pulumi.Input.encodeList<
                  KxVolumeAttachedCluster,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'availabilityZones': ?availabilityZones,
      'azMode': ?azMode,
      'createdTimestamp': ?createdTimestamp,
      'description': ?description,
      'environmentId': ?environmentId,
      'lastModifiedTimestamp': ?lastModifiedTimestamp,
      'name': ?name,
      'nas1Configurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<KxVolumeNas1Configuration>,
            List<Map<String, dynamic>>
          >(
            nas1Configurations,
            (value) =>
                pulumi.Input.encodeList<
                  KxVolumeNas1Configuration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'status': ?status,
      'statusReason': ?statusReason,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      attachedClusters: pulumi.decodeOptionalInput(
        map['attachedClusters'],
        (value) =>
            pulumi.decodeObjectList(value, KxVolumeAttachedCluster.fromMap),
      ),
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azMode: pulumi.decodeOptionalInput(map['azMode'], pulumi.decodeString),
      createdTimestamp: pulumi.decodeOptionalInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      lastModifiedTimestamp: pulumi.decodeOptionalInput(
        map['lastModifiedTimestamp'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nas1Configurations: pulumi.decodeOptionalInput(
        map['nas1Configurations'],
        (value) =>
            pulumi.decodeObjectList(value, KxVolumeNas1Configuration.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptionalInput(
        map['statusReason'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
