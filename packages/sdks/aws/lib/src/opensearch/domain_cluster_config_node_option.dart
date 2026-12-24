// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_cluster_config_node_option_node_config.dart';

class const DomainClusterConfigNodeOption({
  /// Container to specify sizing of a node type.
  final pulumi.Input<DomainClusterConfigNodeOptionNodeConfig?>? nodeConfig,

  /// Type of node this configuration describes. Valid values: `coordinator`.
  final pulumi.Input<String?>? nodeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DomainClusterConfigNodeOptionNodeConfig,
            Map<String, dynamic>
          >(nodeConfig, (value) => value.toMap()),
      'nodeType': ?nodeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeConfig: pulumi.decodeOptionalObjectInput(
        map['nodeConfig'],
        DomainClusterConfigNodeOptionNodeConfig.fromMap,
      ),
      nodeType: pulumi.decodeOptionalInput(
        map['nodeType'],
        pulumi.decodeString,
      ),
    );
  }
}
