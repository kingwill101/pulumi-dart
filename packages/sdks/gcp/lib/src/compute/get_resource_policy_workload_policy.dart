// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetResourcePolicyWorkloadPolicy({
  /// The accelerator topology. This field can be set only when the workload policy type is HIGH_THROUGHPUT
  /// and cannot be set if max topology distance is set.
  required final pulumi.Input<String> acceleratorTopology,

  /// Specifies the connection mode for the accelerator topology.
  /// Supported values are:
  /// * 'AUTO_CONNECT': The interconnected chips are pre-configured at the time of VM creation.
  /// * 'PROVISION_ONLY': The interconnected chips are connected on demand. At the time of VM creation, the chips are not connected.
  ///
  /// If not specified, the default is AUTO_CONNECT.
  /// This field can be set only when the workload policy type is HIGH_THROUGHPUT and cannot be set if max topology distance is set. Possible values: ["AUTO_CONNECT", "PROVISION_ONLY"]
  required final pulumi.Input<String> acceleratorTopologyMode,

  /// The maximum topology distance. This field can be set only when the workload policy type is HIGH_THROUGHPUT
  /// and cannot be set if accelerator topology or accelerator topology mode is set. Possible values: ["BLOCK", "CLUSTER", "SUBBLOCK"]
  required final pulumi.Input<String> maxTopologyDistance,

  /// The type of workload policy. Possible values: ["HIGH_AVAILABILITY", "HIGH_THROUGHPUT"]
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorTopology': acceleratorTopology,
      'acceleratorTopologyMode': acceleratorTopologyMode,
      'maxTopologyDistance': maxTopologyDistance,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorTopology: pulumi.decodeInput(
        map['acceleratorTopology'],
        pulumi.decodeString,
      ),
      acceleratorTopologyMode: pulumi.decodeInput(
        map['acceleratorTopologyMode'],
        pulumi.decodeString,
      ),
      maxTopologyDistance: pulumi.decodeInput(
        map['maxTopologyDistance'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
