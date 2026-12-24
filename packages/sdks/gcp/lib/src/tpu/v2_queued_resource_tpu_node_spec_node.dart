// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_queued_resource_tpu_node_spec_node_network_config.dart';

class const V2QueuedResourceTpuNodeSpecNode({
  /// TPU accelerator type for the TPU. If not specified, this defaults to 'v2-8'.
  final pulumi.Input<String?>? acceleratorType,

  /// Text description of the TPU.
  final pulumi.Input<String?>? description,

  /// Network configurations for the TPU node.
  /// Structure is documented below.
  final pulumi.Input<V2QueuedResourceTpuNodeSpecNodeNetworkConfig?>?
  networkConfig,

  /// Runtime version for the TPU.
  required final pulumi.Input<String> runtimeVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorType': ?acceleratorType,
      'description': ?description,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            V2QueuedResourceTpuNodeSpecNodeNetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'runtimeVersion': runtimeVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorType: pulumi.decodeOptionalInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        V2QueuedResourceTpuNodeSpecNodeNetworkConfig.fromMap,
      ),
      runtimeVersion: pulumi.decodeInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
