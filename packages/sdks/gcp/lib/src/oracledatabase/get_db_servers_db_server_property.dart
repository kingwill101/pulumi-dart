// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDbServersDbServerProperty({
  /// Output only
  required final pulumi.Input<List<String>> dbNodeIds,

  /// Output only
  required final pulumi.Input<int> dbNodeStorageSizeGb,

  /// Output only
  required final pulumi.Input<int> maxDbNodeStorageSizeGb,

  /// Output only
  required final pulumi.Input<int> maxMemorySizeGb,

  /// Output only
  required final pulumi.Input<int> maxOcpuCount,

  /// Output only
  required final pulumi.Input<int> memorySizeGb,

  /// Output only
  required final pulumi.Input<String> ocid,

  /// Output only
  required final pulumi.Input<int> ocpuCount,

  /// Output only
  required final pulumi.Input<String> state,

  /// Output only
  required final pulumi.Input<int> vmCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbNodeIds': dbNodeIds,
      'dbNodeStorageSizeGb': dbNodeStorageSizeGb,
      'maxDbNodeStorageSizeGb': maxDbNodeStorageSizeGb,
      'maxMemorySizeGb': maxMemorySizeGb,
      'maxOcpuCount': maxOcpuCount,
      'memorySizeGb': memorySizeGb,
      'ocid': ocid,
      'ocpuCount': ocpuCount,
      'state': state,
      'vmCount': vmCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbNodeIds: pulumi.decodeInput(
        map['dbNodeIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dbNodeStorageSizeGb: pulumi.decodeInput(
        map['dbNodeStorageSizeGb'],
        pulumi.decodeInt,
      ),
      maxDbNodeStorageSizeGb: pulumi.decodeInput(
        map['maxDbNodeStorageSizeGb'],
        pulumi.decodeInt,
      ),
      maxMemorySizeGb: pulumi.decodeInput(
        map['maxMemorySizeGb'],
        pulumi.decodeInt,
      ),
      maxOcpuCount: pulumi.decodeInput(map['maxOcpuCount'], pulumi.decodeInt),
      memorySizeGb: pulumi.decodeInput(map['memorySizeGb'], pulumi.decodeInt),
      ocid: pulumi.decodeInput(map['ocid'], pulumi.decodeString),
      ocpuCount: pulumi.decodeInput(map['ocpuCount'], pulumi.decodeInt),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      vmCount: pulumi.decodeInput(map['vmCount'], pulumi.decodeInt),
    );
  }
}
