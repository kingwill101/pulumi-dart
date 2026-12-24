// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerRecipeInstanceConfigurationBlockDeviceMappingEbs({
  /// Whether to delete the volume on termination. Defaults to unset, which is the value inherited from the parent image.
  final pulumi.Input<String?>? deleteOnTermination,

  /// Whether to encrypt the volume. Defaults to unset, which is the value inherited from the parent image.
  final pulumi.Input<String?>? encrypted,

  /// Number of Input/Output (I/O) operations per second to provision for an `io1` or `io2` volume.
  final pulumi.Input<int?>? iops,

  /// ARN of the KMS Key for encryption.
  final pulumi.Input<String?>? kmsKeyId,

  /// Identifier of the EC2 Volume Snapshot.
  final pulumi.Input<String?>? snapshotId,

  /// For GP3 volumes only. The throughput in MiB/s that the volume supports.
  final pulumi.Input<int?>? throughput,

  /// Size of the volume, in GiB.
  final pulumi.Input<int?>? volumeSize,

  /// Type of the volume. For example, `gp2` or `io2`.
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
