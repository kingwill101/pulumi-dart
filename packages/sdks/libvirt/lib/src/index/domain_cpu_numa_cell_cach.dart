// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_cpu_numa_cell_cach_line.dart';
import 'domain_cpu_numa_cell_cach_size.dart';

class const DomainCpuNumaCellCach({
  /// Configures the number of ways in which cache lines can be mapped into the cache.
  required final pulumi.Input<String> associativity,

  /// Sets the cache level in the cache hierarchy, indicating whether it is L1, L2, L3, etc.
  required final pulumi.Input<double> level,

  /// Specifies the cache line size which dictates how much data is fetched from memory in one cache transaction.
  final pulumi.Input<DomainCpuNumaCellCachLine?>? line,

  /// Specifies the cache management policy that dictates how cache entries are allocated and evicted.
  required final pulumi.Input<String> policy,

  /// Configures the total size of the cache, determining its capacity for storing cache lines.
  final pulumi.Input<DomainCpuNumaCellCachSize?>? size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associativity': associativity,
      'level': level,
      'line':
          ?pulumi.Input.mapOptionalInputValue<
            DomainCpuNumaCellCachLine,
            Map<String, dynamic>
          >(line, (value) => value.toMap()),
      'policy': policy,
      'size':
          ?pulumi.Input.mapOptionalInputValue<
            DomainCpuNumaCellCachSize,
            Map<String, dynamic>
          >(size, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associativity: pulumi.decodeInput(
        map['associativity'],
        pulumi.decodeString,
      ),
      level: pulumi.decodeInput(map['level'], pulumi.decodeNumber),
      line: pulumi.decodeOptionalObjectInput(
        map['line'],
        DomainCpuNumaCellCachLine.fromMap,
      ),
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
      size: pulumi.decodeOptionalObjectInput(
        map['size'],
        DomainCpuNumaCellCachSize.fromMap,
      ),
    );
  }
}
