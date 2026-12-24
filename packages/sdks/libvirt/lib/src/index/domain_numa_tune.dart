// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_numa_tune_mem_node.dart';
import 'domain_numa_tune_memory.dart';

class const DomainNumaTune({
  /// Configures the specific NUMA node settings including memory assignments and other parameters.
  final pulumi.Input<List<DomainNumaTuneMemNode>?>? memNodes,

  /// Configures the total memory settings for NUMA nodes, controlling overall memory usage policy.
  final pulumi.Input<DomainNumaTuneMemory?>? memory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'memNodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainNumaTuneMemNode>,
            List<Map<String, dynamic>>
          >(
            memNodes,
            (value) =>
                pulumi.Input.encodeList<
                  DomainNumaTuneMemNode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memory':
          ?pulumi.Input.mapOptionalInputValue<
            DomainNumaTuneMemory,
            Map<String, dynamic>
          >(memory, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      memNodes: pulumi.decodeOptionalInput(
        map['memNodes'],
        (value) =>
            pulumi.decodeObjectList(value, DomainNumaTuneMemNode.fromMap),
      ),
      memory: pulumi.decodeOptionalObjectInput(
        map['memory'],
        DomainNumaTuneMemory.fromMap,
      ),
    );
  }
}
