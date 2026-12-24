// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_domain_cluster_config_node_option_node_config.dart';

class const GetDomainClusterConfigNodeOption({
  /// Sizing of a node type.
  required final pulumi.Input<List<GetDomainClusterConfigNodeOptionNodeConfig>>
  nodeConfigs,

  /// Type of node this configuration describes.
  required final pulumi.Input<String> nodeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeConfigs':
          pulumi.Input.mapInputValue<
            List<GetDomainClusterConfigNodeOptionNodeConfig>,
            List<Map<String, dynamic>>
          >(
            nodeConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDomainClusterConfigNodeOptionNodeConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodeType': nodeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeConfigs: pulumi.decodeInput(
        map['nodeConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainClusterConfigNodeOptionNodeConfig.fromMap,
        ),
      ),
      nodeType: pulumi.decodeInput(map['nodeType'], pulumi.decodeString),
    );
  }
}
