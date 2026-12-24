// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LaunchTemplateBlockDeviceMappingEbs({
  /// Whether the volume should be destroyed on instance termination.
  /// See [Preserving Amazon EBS Volumes on Instance Termination](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/preserving-volumes-on-termination.html) for more information.
  final pulumi.Input<String?>? deleteOnTermination,

  /// Enables [EBS encryption](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/EBSEncryption.html) on the volume.
  /// Cannot be used with `snapshotId`.
  final pulumi.Input<String?>? encrypted,

  /// The amount of provisioned [IOPS](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebs-io-characteristics.html).
  /// This must be set with a `volumeType` of `"io1/io2/gp3"`.
  final pulumi.Input<int?>? iops,

  /// Identifier (key ID, key alias, key ARN, or alias ARN) of the customer managed KMS key to use for EBS encryption.
  /// `encrypted` must be set to `true` when this is set.
  final pulumi.Input<String?>? kmsKeyId,

  /// The Snapshot ID to mount.
  final pulumi.Input<String?>? snapshotId,

  /// The throughput to provision for a `gp3` volume in MiB/s (specified as an integer, e.g., 500), with a maximum of 1,000 MiB/s.
  final pulumi.Input<int?>? throughput,

  /// The volume initialization rate in MiB/s (specified as an integer, e.g. 100), with a minimum of 100 MiB/s and maximum of 300 MiB/s.
  final pulumi.Input<int?>? volumeInitializationRate,

  /// The size of the volume in gigabytes.
  final pulumi.Input<int?>? volumeSize,

  /// The volume type.
  /// Can be one of `standard`, `gp2`, `gp3`, `io1`, `io2`, `sc1` or `st1`.
  final pulumi.Input<String?>? volumeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteOnTermination': ?deleteOnTermination,
      'encrypted': ?encrypted,
      'iops': ?iops,
      'kmsKeyId': ?kmsKeyId,
      'snapshotId': ?snapshotId,
      'throughput': ?throughput,
      'volumeInitializationRate': ?volumeInitializationRate,
      'volumeSize': ?volumeSize,
      'volumeType': ?volumeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteOnTermination: pulumi.decodeOptionalInput(
        map['deleteOnTermination'],
        pulumi.decodeString,
      ),
      encrypted: pulumi.decodeOptionalInput(
        map['encrypted'],
        pulumi.decodeString,
      ),
      iops: pulumi.decodeOptionalInput(map['iops'], pulumi.decodeInt),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      snapshotId: pulumi.decodeOptionalInput(
        map['snapshotId'],
        pulumi.decodeString,
      ),
      throughput: pulumi.decodeOptionalInput(
        map['throughput'],
        pulumi.decodeInt,
      ),
      volumeInitializationRate: pulumi.decodeOptionalInput(
        map['volumeInitializationRate'],
        pulumi.decodeInt,
      ),
      volumeSize: pulumi.decodeOptionalInput(
        map['volumeSize'],
        pulumi.decodeInt,
      ),
      volumeType: pulumi.decodeOptionalInput(
        map['volumeType'],
        pulumi.decodeString,
      ),
    );
  }
}
