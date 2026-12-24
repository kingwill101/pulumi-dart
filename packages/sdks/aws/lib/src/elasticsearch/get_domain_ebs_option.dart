// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDomainEbsOption({
  /// Whether EBS volumes are attached to data nodes in the domain.
  required final pulumi.Input<bool> ebsEnabled,

  /// The baseline input/output (I/O) performance of EBS volumes attached to data nodes.
  required final pulumi.Input<int> iops,

  /// The throughput (in MiB/s) of the EBS volumes attached to data nodes.
  required final pulumi.Input<int> throughput,

  /// The size of EBS volumes attached to data nodes (in GB).
  required final pulumi.Input<int> volumeSize,

  /// The type of EBS volumes attached to data nodes.
  required final pulumi.Input<String> volumeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ebsEnabled': ebsEnabled,
      'iops': iops,
      'throughput': throughput,
      'volumeSize': volumeSize,
      'volumeType': volumeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ebsEnabled: pulumi.decodeInput(map['ebsEnabled'], pulumi.decodeBool),
      iops: pulumi.decodeInput(map['iops'], pulumi.decodeInt),
      throughput: pulumi.decodeInput(map['throughput'], pulumi.decodeInt),
      volumeSize: pulumi.decodeInput(map['volumeSize'], pulumi.decodeInt),
      volumeType: pulumi.decodeInput(map['volumeType'], pulumi.decodeString),
    );
  }
}
