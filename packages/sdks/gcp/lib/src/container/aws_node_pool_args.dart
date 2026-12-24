// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_node_pool_autoscaling.dart';
import 'aws_node_pool_config.dart';
import 'aws_node_pool_kubelet_config.dart';
import 'aws_node_pool_management.dart';
import 'aws_node_pool_max_pods_constraint.dart';
import 'aws_node_pool_update_settings.dart';

/// {@template pulumi_container_aws_node_pool_aws_node_pool_args_doc}
/// The set of arguments for AwsNodePool.
/// {@endtemplate}
/// {@macro pulumi_container_aws_node_pool_aws_node_pool_args_doc}
class const AwsNodePoolArgs({
  /// Optional. Annotations on the node pool. This field has the same restrictions as Kubernetes annotations. The total size of all keys and values combined is limited to 256k. Key can have 2 segments: prefix (optional) and name (required), separated by a slash (/). Prefix must be a DNS subdomain. Name must be 63 characters or less, begin and end with alphanumerics, with dashes (-), underscores (_), dots (.), and alphanumerics between.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Autoscaler configuration for this node pool.
  required final pulumi.Input<AwsNodePoolAutoscaling> autoscaling,

  /// The awsCluster for the resource
  required final pulumi.Input<String> cluster,

  /// The configuration of the node pool.
  required final pulumi.Input<AwsNodePoolConfig> config,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The kubelet configuration for the node pool.
  final pulumi.Input<AwsNodePoolKubeletConfig?>? kubeletConfig,

  /// The location for the resource
  required final pulumi.Input<String> location,

  /// The Management configuration for this node pool.
  final pulumi.Input<AwsNodePoolManagement?>? management,

  /// The constraint on the maximum number of pods that can be run simultaneously on a node in the node pool.
  required final pulumi.Input<AwsNodePoolMaxPodsConstraint> maxPodsConstraint,

  /// The name of this resource.
  final pulumi.Input<String?>? name,

  /// The project for the resource
  final pulumi.Input<String?>? project,

  /// The subnet where the node pool node run.
  required final pulumi.Input<String> subnetId,

  /// Optional. Update settings control the speed and disruption of the node pool update.
  final pulumi.Input<AwsNodePoolUpdateSettings?>? updateSettings,

  /// The Kubernetes version to run on this node pool (e.g. `1.19.10-gke.1000`). You can list all supported versions on a given Google Cloud region by calling GetAwsServerConfig.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'autoscaling':
          pulumi.Input.mapInputValue<
            AwsNodePoolAutoscaling,
            Map<String, dynamic>
          >(autoscaling, (value) => value.toMap()),
      'cluster': cluster,
      'config':
          pulumi.Input.mapInputValue<AwsNodePoolConfig, Map<String, dynamic>>(
            config,
            (value) => value.toMap(),
          ),
      'deletionPolicy': ?deletionPolicy,
      'kubeletConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AwsNodePoolKubeletConfig,
            Map<String, dynamic>
          >(kubeletConfig, (value) => value.toMap()),
      'location': location,
      'management':
          ?pulumi.Input.mapOptionalInputValue<
            AwsNodePoolManagement,
            Map<String, dynamic>
          >(management, (value) => value.toMap()),
      'maxPodsConstraint':
          pulumi.Input.mapInputValue<
            AwsNodePoolMaxPodsConstraint,
            Map<String, dynamic>
          >(maxPodsConstraint, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'subnetId': subnetId,
      'updateSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AwsNodePoolUpdateSettings,
            Map<String, dynamic>
          >(updateSettings, (value) => value.toMap()),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      autoscaling: pulumi.decodeObjectInput(
        map['autoscaling'],
        AwsNodePoolAutoscaling.fromMap,
      ),
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
      config: pulumi.decodeObjectInput(
        map['config'],
        AwsNodePoolConfig.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      kubeletConfig: pulumi.decodeOptionalObjectInput(
        map['kubeletConfig'],
        AwsNodePoolKubeletConfig.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      management: pulumi.decodeOptionalObjectInput(
        map['management'],
        AwsNodePoolManagement.fromMap,
      ),
      maxPodsConstraint: pulumi.decodeObjectInput(
        map['maxPodsConstraint'],
        AwsNodePoolMaxPodsConstraint.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      updateSettings: pulumi.decodeOptionalObjectInput(
        map['updateSettings'],
        AwsNodePoolUpdateSettings.fromMap,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
