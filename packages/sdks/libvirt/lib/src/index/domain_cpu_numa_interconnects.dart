// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_cpu_numa_interconnects_bandwidth.dart';
import 'domain_cpu_numa_interconnects_latency.dart';

class const DomainCpuNumaInterconnects({
  /// Configures the bandwidth characteristics for the interconnects among the NUMA nodes.
  final pulumi.Input<List<DomainCpuNumaInterconnectsBandwidth>?>? bandwidths,

  /// Specifies the latency measures associated with the interconnections between NUMA nodes.
  final pulumi.Input<List<DomainCpuNumaInterconnectsLatency>?>? latencies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidths':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainCpuNumaInterconnectsBandwidth>,
            List<Map<String, dynamic>>
          >(
            bandwidths,
            (value) =>
                pulumi.Input.encodeList<
                  DomainCpuNumaInterconnectsBandwidth,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'latencies':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainCpuNumaInterconnectsLatency>,
            List<Map<String, dynamic>>
          >(
            latencies,
            (value) =>
                pulumi.Input.encodeList<
                  DomainCpuNumaInterconnectsLatency,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidths: pulumi.decodeOptionalInput(
        map['bandwidths'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainCpuNumaInterconnectsBandwidth.fromMap,
        ),
      ),
      latencies: pulumi.decodeOptionalInput(
        map['latencies'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainCpuNumaInterconnectsLatency.fromMap,
        ),
      ),
    );
  }
}
