// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_node_pool_config.dart';
import 'vmware_node_pool_node_pool_autoscaling.dart';

/// {@template pulumi_gkeonprem_v_mware_node_pool_vmware_node_pool_args_doc}
/// The set of arguments for VMwareNodePool.
/// {@endtemplate}
/// {@macro pulumi_gkeonprem_v_mware_node_pool_vmware_node_pool_args_doc}
class const VMwareNodePoolArgs({
  /// Annotations on the node Pool.
  /// This field has the same restrictions as Kubernetes annotations.
  /// The total size of all keys and values combined is limited to 256k.
  /// Key can have 2 segments: prefix (optional) and name (required),
  /// separated by a slash (/).
  /// Prefix must be a DNS subdomain.
  /// Name must be 63 characters or less, begin and end with alphanumerics,
  /// with dashes (-), underscores (_), dots (.), and alphanumerics between.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// The node configuration of the node pool.
  /// Structure is documented below.
  required final pulumi.Input<VMwareNodePoolConfig> config,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The display name for the node pool.
  final pulumi.Input<String?>? displayName,

  /// The location of the resource.
  required final pulumi.Input<String> location,

  /// The vmware node pool name.
  final pulumi.Input<String?>? name,

  /// Node Pool autoscaling config for the node pool.
  /// Structure is documented below.
  final pulumi.Input<VMwareNodePoolNodePoolAutoscaling?>? nodePoolAutoscaling,

  /// Anthos version for the node pool. Defaults to the user cluster version.
  final pulumi.Input<String?>? onPremVersion,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The cluster this node pool belongs to.
  required final pulumi.Input<String> vmwareCluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'config':
          pulumi.Input.mapInputValue<
            VMwareNodePoolConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'location': location,
      'name': ?name,
      'nodePoolAutoscaling':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareNodePoolNodePoolAutoscaling,
            Map<String, dynamic>
          >(nodePoolAutoscaling, (value) => value.toMap()),
      'onPremVersion': ?onPremVersion,
      'project': ?project,
      'vmwareCluster': vmwareCluster,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      config: pulumi.decodeObjectInput(
        map['config'],
        VMwareNodePoolConfig.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodePoolAutoscaling: pulumi.decodeOptionalObjectInput(
        map['nodePoolAutoscaling'],
        VMwareNodePoolNodePoolAutoscaling.fromMap,
      ),
      onPremVersion: pulumi.decodeOptionalInput(
        map['onPremVersion'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      vmwareCluster: pulumi.decodeInput(
        map['vmwareCluster'],
        pulumi.decodeString,
      ),
    );
  }
}
