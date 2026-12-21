// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class DomainEbsOptions {
  /// Whether EBS volumes are attached to data nodes in the domain.
  final pulumi.Input<bool> ebsEnabled;
  /// Baseline input/output (I/O) performance of EBS volumes attached to data nodes. Applicable only for the GP3 and Provisioned IOPS EBS volume types.
  final pulumi.Input<int?>? iops;
  /// Throughput (in MiB/s) of the EBS volumes attached to data nodes. Required if `volumeType` is set to `gp3`. Applicable only for the gp3 volume type.
  final pulumi.Input<int?>? throughput;
  /// Size of EBS volumes attached to data nodes (in GiB). Required if `ebsEnabled` is set to `true`.
  final pulumi.Input<int?>? volumeSize;
  /// Type of EBS volumes attached to data nodes.
  final pulumi.Input<String?>? volumeType;

  /// Creates a new [DomainEbsOptions].
  /// [ebsEnabled] Whether EBS volumes are attached to data nodes in the domain.
  /// [iops] Baseline input/output (I/O) performance of EBS volumes attached to data nodes. Applicable only for the GP3 and Provisioned IOPS EBS volume types.
  /// [throughput] Throughput (in MiB/s) of the EBS volumes attached to data nodes. Required if `volumeType` is set to `gp3`. Applicable only for the gp3 volume type.
  /// [volumeSize] Size of EBS volumes attached to data nodes (in GiB). Required if `ebsEnabled` is set to `true`.
  /// [volumeType] Type of EBS volumes attached to data nodes.
  const DomainEbsOptions({
    required this.ebsEnabled,
    this.iops,
    this.throughput,
    this.volumeSize,
    this.volumeType,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ebsEnabled': ebsEnabled,
      'iops': ?iops,
      'throughput': ?throughput,
      'volumeSize': ?volumeSize,
      'volumeType': ?volumeType,
    };
  }

  factory DomainEbsOptions.fromMap(Map<String, dynamic> map) {
    return DomainEbsOptions(
      ebsEnabled: pulumi.Input.fromValue(map['ebsEnabled'] as bool),
      iops: (() { final guardedValue = map['iops']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      throughput: (() { final guardedValue = map['throughput']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      volumeSize: (() { final guardedValue = map['volumeSize']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      volumeType: (() { final guardedValue = map['volumeType']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
