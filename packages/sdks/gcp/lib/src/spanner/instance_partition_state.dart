// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_partition_autoscaling_config.dart';

/// Input properties used for looking up and filtering InstancePartition resources.
class const InstancePartitionState({
  /// The autoscaling configuration. Autoscaling is enabled if this field is set.
  /// Exactly one of either node_count, processing_units, or autoscalingConfig must be
  /// present. When autoscaling is enabled, nodeCount and processingUnits are treated as
  /// OUTPUT_ONLY fields and reflect the current compute capacity allocated to the
  /// instance partition.
  /// Structure is documented below.
  final pulumi.Input<InstancePartitionAutoscalingConfig?>? autoscalingConfig,

  /// The name of the instance partition's configuration (similar to a region) which
  /// defines the geographic placement and replication of data in this instance partition.
  final pulumi.Input<String?>? config,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The descriptive name for this instance partition as it appears in UIs.
  /// Must be unique per project and between 4 and 30 characters in length.
  final pulumi.Input<String?>? displayName,

  /// The instance to create the instance partition in.
  final pulumi.Input<String?>? instance,

  /// A unique identifier for the instance partition, which cannot be changed after
  /// the instance partition is created. The name must be between 2 and 64 characters
  /// and match the regular expression [a-z][a-z0-9\\-]{0,61}[a-z0-9].
  final pulumi.Input<String?>? name,

  /// The number of nodes allocated to this instance partition. One node equals
  /// 1000 processing units. Exactly one of either node_count, processing_units,
  /// or autoscalingConfig must be present.
  final pulumi.Input<int?>? nodeCount,

  /// The number of processing units allocated to this instance partition.
  /// Exactly one of either node_count, processing_units, or autoscalingConfig
  /// must be present.
  final pulumi.Input<int?>? processingUnits,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The current instance partition state. Possible values are:
  /// CREATING: The instance partition is being created. Resources are being
  /// allocated for the instance partition.
  /// READY: The instance partition has been allocated resources and is ready for use.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstancePartitionAutoscalingConfig,
            Map<String, dynamic>
          >(autoscalingConfig, (value) => value.toMap()),
      'config': ?config,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'instance': ?instance,
      'name': ?name,
      'nodeCount': ?nodeCount,
      'processingUnits': ?processingUnits,
      'project': ?project,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingConfig: pulumi.decodeOptionalObjectInput(
        map['autoscalingConfig'],
        InstancePartitionAutoscalingConfig.fromMap,
      ),
      config: pulumi.decodeOptionalInput(map['config'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      processingUnits: pulumi.decodeOptionalInput(
        map['processingUnits'],
        pulumi.decodeInt,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
