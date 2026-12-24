// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_cpu_numa_cell.dart';
import 'domain_cpu_numa_interconnects.dart';

class const DomainCpuNuma({
  /// Defines specific CPU NUMA cell properties, allowing for fine-tuning of resources.
  final pulumi.Input<List<DomainCpuNumaCell>?>? cells,

  /// Defines the interconnects between NUMA nodes, configuring how they communicate.
  final pulumi.Input<DomainCpuNumaInterconnects?>? interconnects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cells':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainCpuNumaCell>,
            List<Map<String, dynamic>>
          >(
            cells,
            (value) =>
                pulumi.Input.encodeList<
                  DomainCpuNumaCell,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'interconnects':
          ?pulumi.Input.mapOptionalInputValue<
            DomainCpuNumaInterconnects,
            Map<String, dynamic>
          >(interconnects, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cells: pulumi.decodeOptionalInput(
        map['cells'],
        (value) => pulumi.decodeObjectList(value, DomainCpuNumaCell.fromMap),
      ),
      interconnects: pulumi.decodeOptionalObjectInput(
        map['interconnects'],
        DomainCpuNumaInterconnects.fromMap,
      ),
    );
  }
}
