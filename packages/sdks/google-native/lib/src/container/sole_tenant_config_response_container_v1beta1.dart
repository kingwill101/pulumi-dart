// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_affinity_response_container_v1beta1.dart';

/// SoleTenantConfig contains the NodeAffinities to specify what shared sole tenant node groups should back the node pool.
class const SoleTenantConfigResponseContainerV1beta1({
  /// NodeAffinities used to match to a shared sole tenant node group.
  required final pulumi.Input<List<NodeAffinityResponseContainerV1beta1>>
  nodeAffinities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeAffinities':
          pulumi.Input.mapInputValue<
            List<NodeAffinityResponseContainerV1beta1>,
            List<Map<String, dynamic>>
          >(
            nodeAffinities,
            (value) =>
                pulumi.Input.encodeList<
                  NodeAffinityResponseContainerV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeAffinities: pulumi.decodeInput(
        map['nodeAffinities'],
        (value) => pulumi.decodeObjectList(
          value,
          NodeAffinityResponseContainerV1beta1.fromMap,
        ),
      ),
    );
  }
}
