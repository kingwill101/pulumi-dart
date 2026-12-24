// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLaunchConfigurationRootBlockDevice({
  /// Whether the EBS Volume will be deleted on instance termination.
  required final pulumi.Input<bool> deleteOnTermination,

  /// Whether the volume is Encrypted.
  required final pulumi.Input<bool> encrypted,

  /// Provisioned IOPs of the volume.
  required final pulumi.Input<int> iops,

  /// Throughput of the volume.
  required final pulumi.Input<int> throughput,

  /// Size of the volume.
  required final pulumi.Input<int> volumeSize,

  /// Type of the volume.
  required final pulumi.Input<String> volumeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteOnTermination': deleteOnTermination,
      'encrypted': encrypted,
      'iops': iops,
      'throughput': throughput,
      'volumeSize': volumeSize,
      'volumeType': volumeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteOnTermination: pulumi.decodeInput(
        map['deleteOnTermination'],
        pulumi.decodeBool,
      ),
      encrypted: pulumi.decodeInput(map['encrypted'], pulumi.decodeBool),
      iops: pulumi.decodeInput(map['iops'], pulumi.decodeInt),
      throughput: pulumi.decodeInput(map['throughput'], pulumi.decodeInt),
      volumeSize: pulumi.decodeInput(map['volumeSize'], pulumi.decodeInt),
      volumeType: pulumi.decodeInput(map['volumeType'], pulumi.decodeString),
    );
  }
}
