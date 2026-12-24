// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDbNodesDbNodeProperty({
  /// Output only
  required final pulumi.Input<int> dbNodeStorageSizeGb,

  /// Output only
  required final pulumi.Input<String> dbServerOcid,

  /// Output only
  required final pulumi.Input<String> hostname,

  /// Output only
  required final pulumi.Input<int> memorySizeGb,

  /// Output only
  required final pulumi.Input<String> ocid,

  /// Output only
  required final pulumi.Input<int> ocpuCount,

  /// Output only
  required final pulumi.Input<String> state,

  /// Output only
  required final pulumi.Input<int> totalCpuCoreCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbNodeStorageSizeGb': dbNodeStorageSizeGb,
      'dbServerOcid': dbServerOcid,
      'hostname': hostname,
      'memorySizeGb': memorySizeGb,
      'ocid': ocid,
      'ocpuCount': ocpuCount,
      'state': state,
      'totalCpuCoreCount': totalCpuCoreCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbNodeStorageSizeGb: pulumi.decodeInput(
        map['dbNodeStorageSizeGb'],
        pulumi.decodeInt,
      ),
      dbServerOcid: pulumi.decodeInput(
        map['dbServerOcid'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      memorySizeGb: pulumi.decodeInput(map['memorySizeGb'], pulumi.decodeInt),
      ocid: pulumi.decodeInput(map['ocid'], pulumi.decodeString),
      ocpuCount: pulumi.decodeInput(map['ocpuCount'], pulumi.decodeInt),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      totalCpuCoreCount: pulumi.decodeInput(
        map['totalCpuCoreCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
