// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_pool_local_disk_encryption.dart';
import 'node_pool_node_config.dart';

/// {@template pulumi_edgecontainer_node_pool_node_pool_args_doc}
/// The set of arguments for NodePool.
/// {@endtemplate}
/// {@macro pulumi_edgecontainer_node_pool_node_pool_args_doc}
class const NodePoolArgs({
  /// The name of the target Distributed Cloud Edge Cluster.
  required final pulumi.Input<String> cluster,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Labels associated with this resource.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Local disk encryption options. This field is only used when enabling CMEK support.
  /// Structure is documented below.
  final pulumi.Input<NodePoolLocalDiskEncryption?>? localDiskEncryption,

  /// The location of the resource.
  required final pulumi.Input<String> location,

  /// Only machines matching this filter will be allowed to join the node pool.
  /// The filtering language accepts strings like "name=&lt;name&gt;", and is
  /// documented in more detail in [AIP-160](https://google.aip.dev/160).
  final pulumi.Input<String?>? machineFilter,

  /// The resource name of the node pool.
  final pulumi.Input<String?>? name,

  /// Configuration for each node in the NodePool
  /// Structure is documented below.
  final pulumi.Input<NodePoolNodeConfig?>? nodeConfig,

  /// The number of nodes in the pool.
  required final pulumi.Input<int> nodeCount,

  /// Name of the Google Distributed Cloud Edge zone where this node pool will be created. For example: `us-central1-edge-customer-a`.
  required final pulumi.Input<String> nodeLocation,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cluster': cluster,
      'deletionPolicy': ?deletionPolicy,
      'labels': ?labels,
      'localDiskEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolLocalDiskEncryption,
            Map<String, dynamic>
          >(localDiskEncryption, (value) => value.toMap()),
      'location': location,
      'machineFilter': ?machineFilter,
      'name': ?name,
      'nodeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfig,
            Map<String, dynamic>
          >(nodeConfig, (value) => value.toMap()),
      'nodeCount': nodeCount,
      'nodeLocation': nodeLocation,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      localDiskEncryption: pulumi.decodeOptionalObjectInput(
        map['localDiskEncryption'],
        NodePoolLocalDiskEncryption.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      machineFilter: pulumi.decodeOptionalInput(
        map['machineFilter'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeConfig: pulumi.decodeOptionalObjectInput(
        map['nodeConfig'],
        NodePoolNodeConfig.fromMap,
      ),
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeInt),
      nodeLocation: pulumi.decodeInput(
        map['nodeLocation'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
