// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for a Memcached Node.
class const NodeConfigResponseMemcacheV1beta2({
  /// Number of cpus per Memcached node.
  required final pulumi.Input<int> cpuCount,

  /// Memory size in MiB for each Memcached node.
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
