// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_volume_configuration_managed_ebs_volume_tag_specification.dart';

class const ServiceVolumeConfigurationManagedEbsVolume({
  /// Whether the volume should be encrypted. Default value is `true`.
  final pulumi.Input<bool?>? encrypted,

  /// Linux filesystem type for the volume. For volumes created from a snapshot, same filesystem type must be specified that the volume was using when the snapshot was created. Valid values are `ext3`, `ext4`, `xfs`. Default value is `xfs`.
  final pulumi.Input<String?>? fileSystemType,

  /// Number of I/O operations per second (IOPS).
  final pulumi.Input<int?>? iops,

  /// ARN identifier of the Amazon Web Services KMS key to use for Amazon EBS encryption.
  final pulumi.Input<String?>? kmsKeyId,

  /// Amazon ECS infrastructure IAM role that is used to manage your Amazon Web Services infrastructure. Recommended using the Amazon ECS-managed `AmazonECSInfrastructureRolePolicyForVolumes` IAM policy with this role.
  required final pulumi.Input<String> roleArn,

  /// Size of the volume in GiB. You must specify either a `sizeInGb` or a `snapshotId`. You can optionally specify a volume size greater than or equal to the snapshot size.
  final pulumi.Input<int?>? sizeInGb,

  /// Snapshot that Amazon ECS uses to create the volume. You must specify either a `sizeInGb` or a `snapshotId`.
  final pulumi.Input<String?>? snapshotId,

  /// Tags to apply to the volume. See below.
  final pulumi.Input<
    List<ServiceVolumeConfigurationManagedEbsVolumeTagSpecification>?
  >?
  tagSpecifications,

  /// Throughput to provision for a volume, in MiB/s, with a maximum of 1,000 MiB/s.
  final pulumi.Input<int?>? throughput,

  /// Volume Initialization Rate in MiB/s. You must also specify a `snapshotId`.
  final pulumi.Input<int?>? volumeInitializationRate,

  /// Volume type.
  final pulumi.Input<String?>? volumeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encrypted': ?encrypted,
      'fileSystemType': ?fileSystemType,
      'iops': ?iops,
      'kmsKeyId': ?kmsKeyId,
      'roleArn': roleArn,
      'sizeInGb': ?sizeInGb,
      'snapshotId': ?snapshotId,
      'tagSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceVolumeConfigurationManagedEbsVolumeTagSpecification>,
            List<Map<String, dynamic>>
          >(
            tagSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceVolumeConfigurationManagedEbsVolumeTagSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'throughput': ?throughput,
      'volumeInitializationRate': ?volumeInitializationRate,
      'volumeType': ?volumeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encrypted: pulumi.decodeOptionalInput(
        map['encrypted'],
        pulumi.decodeBool,
      ),
      fileSystemType: pulumi.decodeOptionalInput(
        map['fileSystemType'],
        pulumi.decodeString,
      ),
      iops: pulumi.decodeOptionalInput(map['iops'], pulumi.decodeInt),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      sizeInGb: pulumi.decodeOptionalInput(map['sizeInGb'], pulumi.decodeInt),
      snapshotId: pulumi.decodeOptionalInput(
        map['snapshotId'],
        pulumi.decodeString,
      ),
      tagSpecifications: pulumi.decodeOptionalInput(
        map['tagSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceVolumeConfigurationManagedEbsVolumeTagSpecification.fromMap,
        ),
      ),
      throughput: pulumi.decodeOptionalInput(
        map['throughput'],
        pulumi.decodeInt,
      ),
      volumeInitializationRate: pulumi.decodeOptionalInput(
        map['volumeInitializationRate'],
        pulumi.decodeInt,
      ),
      volumeType: pulumi.decodeOptionalInput(
        map['volumeType'],
        pulumi.decodeString,
      ),
    );
  }
}
