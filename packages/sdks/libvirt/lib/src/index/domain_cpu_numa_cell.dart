// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_cpu_numa_cell_cach.dart';
import 'domain_cpu_numa_cell_distances.dart';

class const DomainCpuNumaCell({
  /// Configures cache settings for each NUMA cell, affecting memory access performance.
  final pulumi.Input<List<DomainCpuNumaCellCach>?>? caches,

  /// Specifies the CPUs assigned to the NUMA cell, mapping physical resources to the virtual domain.
  final pulumi.Input<String?>? cpus,

  /// Indicates whether memory allocations in this NUMA cell can be discarded or reclaimed.
  final pulumi.Input<String?>? discard,

  /// Outlines the distance metrics between CPUs in the NUMA cell and other cells, affecting performance.
  final pulumi.Input<DomainCpuNumaCellDistances?>? distances,

  /// Identifies the unique ID for the NUMA cell, helping manage resource allocation.
  final pulumi.Input<double?>? id,

  /// Configures the memory access attributes related to the NUMA cell, defining access strategies.
  final pulumi.Input<String?>? memAccess,

  /// Specifies the total allocated memory for the NUMA cell, influencing resource management.
  required final pulumi.Input<double> memory,

  /// Sets the unit of measure used for memory associated with the NUMA cell.
  final pulumi.Input<String?>? unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caches':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainCpuNumaCellCach>,
            List<Map<String, dynamic>>
          >(
            caches,
            (value) =>
                pulumi.Input.encodeList<
                  DomainCpuNumaCellCach,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cpus': ?cpus,
      'discard': ?discard,
      'distances':
          ?pulumi.Input.mapOptionalInputValue<
            DomainCpuNumaCellDistances,
            Map<String, dynamic>
          >(distances, (value) => value.toMap()),
      'id': ?id,
      'memAccess': ?memAccess,
      'memory': memory,
      'unit': ?unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caches: pulumi.decodeOptionalInput(
        map['caches'],
        (value) =>
            pulumi.decodeObjectList(value, DomainCpuNumaCellCach.fromMap),
      ),
      cpus: pulumi.decodeOptionalInput(map['cpus'], pulumi.decodeString),
      discard: pulumi.decodeOptionalInput(map['discard'], pulumi.decodeString),
      distances: pulumi.decodeOptionalObjectInput(
        map['distances'],
        DomainCpuNumaCellDistances.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeNumber),
      memAccess: pulumi.decodeOptionalInput(
        map['memAccess'],
        pulumi.decodeString,
      ),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeNumber),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
    );
  }
}
