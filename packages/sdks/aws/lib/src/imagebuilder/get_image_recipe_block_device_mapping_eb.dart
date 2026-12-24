// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImageRecipeBlockDeviceMappingEb({
  /// Whether to delete the volume on termination. Defaults to unset, which is the value inherited from the parent image.
  required final pulumi.Input<String> deleteOnTermination,

  /// Whether to encrypt the volume. Defaults to unset, which is the value inherited from the parent image.
  required final pulumi.Input<String> encrypted,

  /// Number of Input/Output (I/O) operations per second to provision for an `io1` or `io2` volume.
  required final pulumi.Input<int> iops,

  /// ARN of the KMS Key for encryption.
  required final pulumi.Input<String> kmsKeyId,

  /// Identifier of the EC2 Volume Snapshot.
  required final pulumi.Input<String> snapshotId,

  /// For GP3 volumes only. The throughput in MiB/s that the volume supports.
  required final pulumi.Input<int> throughput,

  /// Size of the volume, in GiB.
  required final pulumi.Input<int> volumeSize,

  /// Type of the volume. For example, `gp2` or `io2`.
  required final pulumi.Input<String> volumeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteOnTermination': deleteOnTermination,
      'encrypted': encrypted,
      'iops': iops,
      'kmsKeyId': kmsKeyId,
      'snapshotId': snapshotId,
      'throughput': throughput,
      'volumeSize': volumeSize,
      'volumeType': volumeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteOnTermination: pulumi.decodeInput(
        map['deleteOnTermination'],
        pulumi.decodeString,
      ),
      encrypted: pulumi.decodeInput(map['encrypted'], pulumi.decodeString),
      iops: pulumi.decodeInput(map['iops'], pulumi.decodeInt),
      kmsKeyId: pulumi.decodeInput(map['kmsKeyId'], pulumi.decodeString),
      snapshotId: pulumi.decodeInput(map['snapshotId'], pulumi.decodeString),
      throughput: pulumi.decodeInput(map['throughput'], pulumi.decodeInt),
      volumeSize: pulumi.decodeInput(map['volumeSize'], pulumi.decodeInt),
      volumeType: pulumi.decodeInput(map['volumeType'], pulumi.decodeString),
    );
  }
}
