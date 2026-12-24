// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_pool_node_config_sole_tenant_config_node_affinity.dart';

class const NodePoolNodeConfigSoleTenantConfig({
  /// Specifies the minimum number of vCPUs that each sole tenant node must have to use CPU overcommit. If not specified, the CPU overcommit feature is disabled.
  final pulumi.Input<int?>? minNodeCpus,

  /// .
  required final pulumi.Input<
    List<NodePoolNodeConfigSoleTenantConfigNodeAffinity>
  >
  nodeAffinities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minNodeCpus': ?minNodeCpus,
      'nodeAffinities':
          pulumi.Input.mapInputValue<
            List<NodePoolNodeConfigSoleTenantConfigNodeAffinity>,
            List<Map<String, dynamic>>
          >(
            nodeAffinities,
            (value) =>
                pulumi.Input.encodeList<
                  NodePoolNodeConfigSoleTenantConfigNodeAffinity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minNodeCpus: pulumi.decodeOptionalInput(
        map['minNodeCpus'],
        pulumi.decodeInt,
      ),
      nodeAffinities: pulumi.decodeInput(
        map['nodeAffinities'],
        (value) => pulumi.decodeObjectList(
          value,
          NodePoolNodeConfigSoleTenantConfigNodeAffinity.fromMap,
        ),
      ),
    );
  }
}
