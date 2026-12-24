// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLaunchTemplateBlockDeviceMappingEb({
  required final pulumi.Input<String> deleteOnTermination,
  required final pulumi.Input<String> encrypted,
  required final pulumi.Input<int> iops,
  required final pulumi.Input<String> kmsKeyId,
  required final pulumi.Input<String> snapshotId,
  required final pulumi.Input<int> throughput,
  required final pulumi.Input<int> volumeInitializationRate,
  required final pulumi.Input<int> volumeSize,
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
      'volumeInitializationRate': volumeInitializationRate,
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
      volumeInitializationRate: pulumi.decodeInput(
        map['volumeInitializationRate'],
        pulumi.decodeInt,
      ),
      volumeSize: pulumi.decodeInput(map['volumeSize'], pulumi.decodeInt),
      volumeType: pulumi.decodeInput(map['volumeType'], pulumi.decodeString),
    );
  }
}
