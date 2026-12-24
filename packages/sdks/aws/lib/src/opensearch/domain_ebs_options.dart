// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainEbsOptions({
  /// Whether EBS volumes are attached to data nodes in the domain.
  required final pulumi.Input<bool> ebsEnabled,

  /// Baseline input/output (I/O) performance of EBS volumes attached to data nodes. Applicable only for the GP3 and Provisioned IOPS EBS volume types.
  final pulumi.Input<int?>? iops,

  /// Throughput (in MiB/s) of the EBS volumes attached to data nodes. Required if `volumeType` is set to `gp3`. Applicable only for the gp3 volume type.
  final pulumi.Input<int?>? throughput,

  /// Size of EBS volumes attached to data nodes (in GiB). Required if `ebsEnabled` is set to `true`.
  final pulumi.Input<int?>? volumeSize,

  /// Type of EBS volumes attached to data nodes.
  final pulumi.Input<String?>? volumeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ebsEnabled': ebsEnabled,
      'iops': ?iops,
      'throughput': ?throughput,
      'volumeSize': ?volumeSize,
      'volumeType': ?volumeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ebsEnabled: pulumi.decodeInput(map['ebsEnabled'], pulumi.decodeBool),
      iops: pulumi.decodeOptionalInput(map['iops'], pulumi.decodeInt),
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
