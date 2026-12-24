// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_cpu_tune_memory_tune_monitor.dart';
import 'domain_cpu_tune_memory_tune_node.dart';

class const DomainCpuTuneMemoryTune({
  /// Configures monitoring options for memory tuning, allowing observation of memory usage trends and patterns.
  final pulumi.Input<List<DomainCpuTuneMemoryTuneMonitor>?>? monitors,

  /// Configures specific nodes for memory tuning, allowing targeted adjustments to the memory configuration.
  final pulumi.Input<List<DomainCpuTuneMemoryTuneNode>?>? nodes,

  /// Configures the virtual CPUs associated with memory tuning, indicating which CPUs' memory performance should be adjusted.
  required final pulumi.Input<String> vcpus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monitors':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainCpuTuneMemoryTuneMonitor>,
            List<Map<String, dynamic>>
          >(
            monitors,
            (value) =>
                pulumi.Input.encodeList<
                  DomainCpuTuneMemoryTuneMonitor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainCpuTuneMemoryTuneNode>,
            List<Map<String, dynamic>>
          >(
            nodes,
            (value) =>
                pulumi.Input.encodeList<
                  DomainCpuTuneMemoryTuneNode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vcpus': vcpus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monitors: pulumi.decodeOptionalInput(
        map['monitors'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainCpuTuneMemoryTuneMonitor.fromMap,
        ),
      ),
      nodes: pulumi.decodeOptionalInput(
        map['nodes'],
        (value) =>
            pulumi.decodeObjectList(value, DomainCpuTuneMemoryTuneNode.fromMap),
      ),
      vcpus: pulumi.decodeInput(map['vcpus'], pulumi.decodeString),
    );
  }
}
