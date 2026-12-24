// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_compute_resource_config.dart';

class const ClusterComputeResource({
  /// Describes how a compute resource should be created at runtime.
  /// Structure is documented below.
  required final pulumi.Input<ClusterComputeResourceConfig> config,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            ClusterComputeResourceConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        ClusterComputeResourceConfig.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
