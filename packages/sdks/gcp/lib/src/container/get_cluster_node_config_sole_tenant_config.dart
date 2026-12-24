// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_config_sole_tenant_config_node_affinity.dart';

class const GetClusterNodeConfigSoleTenantConfig({
  /// Specifies the minimum number of vCPUs that each sole tenant node must have to use CPU overcommit. If not specified, the CPU overcommit feature is disabled.
  required final pulumi.Input<int> minNodeCpus,

  /// .
  required final pulumi.Input<
    List<GetClusterNodeConfigSoleTenantConfigNodeAffinity>
  >
  nodeAffinities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minNodeCpus': minNodeCpus,
      'nodeAffinities':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigSoleTenantConfigNodeAffinity>,
            List<Map<String, dynamic>>
          >(
            nodeAffinities,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigSoleTenantConfigNodeAffinity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minNodeCpus: pulumi.decodeInput(map['minNodeCpus'], pulumi.decodeInt),
      nodeAffinities: pulumi.decodeInput(
        map['nodeAffinities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigSoleTenantConfigNodeAffinity.fromMap,
        ),
      ),
    );
  }
}
