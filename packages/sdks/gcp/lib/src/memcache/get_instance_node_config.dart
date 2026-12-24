// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceNodeConfig({
  /// Number of CPUs per node.
  required final pulumi.Input<int> cpuCount,

  /// Memory size in Mebibytes for each memcache node.
  required final pulumi.Input<int> memorySizeMb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuCount': cpuCount,
      'memorySizeMb': memorySizeMb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuCount: pulumi.decodeInput(map['cpuCount'], pulumi.decodeInt),
      memorySizeMb: pulumi.decodeInput(map['memorySizeMb'], pulumi.decodeInt),
    );
  }
}
