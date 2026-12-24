// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'collector_kubernetes_cluster_role.dart';
import 'collector_timeouts.dart';

/// Input properties used for looking up and filtering Collector resources.
class const CollectorState({
  /// ARN of the collector.
  final pulumi.Input<String?>? collectorArn,

  /// ID of the collector.
  final pulumi.Input<String?>? collectorId,

  /// ARN of the AWS Config recorder that the collector provisioned.
  final pulumi.Input<String?>? configRecorderArn,

  /// Time the collector was created.
  final pulumi.Input<String?>? createdAt,

  /// IAM role configuration that Continuum uses to read Kubernetes cluster context. See `kubernetesClusterRole` below.
  final pulumi.Input<CollectorKubernetesClusterRole?>? kubernetesClusterRole,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Collector status: `ACTIVE` or `PENDING_DELETION`.
  final pulumi.Input<String?>? status,
  final pulumi.Input<CollectorTimeouts?>? timeouts,

  /// Collector type. Valid values are `AWS_COLLECTOR`.
  final pulumi.Input<String?>? type,

  /// Time the collector was last updated.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectorArn': ?collectorArn,
      'collectorId': ?collectorId,
      'configRecorderArn': ?configRecorderArn,
      'createdAt': ?createdAt,
      'kubernetesClusterRole':
          ?pulumi.Input.mapOptionalInputValue<
            CollectorKubernetesClusterRole,
            Map<String, dynamic>
          >(kubernetesClusterRole, (value) => value.toMap()),
      'region': ?region,
      'status': ?status,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CollectorTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectorArn: pulumi.decodeOptionalInput(
        map['collectorArn'],
        pulumi.decodeString,
      ),
      collectorId: pulumi.decodeOptionalInput(
        map['collectorId'],
        pulumi.decodeString,
      ),
      configRecorderArn: pulumi.decodeOptionalInput(
        map['configRecorderArn'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      kubernetesClusterRole: pulumi.decodeOptionalObjectInput(
        map['kubernetesClusterRole'],
        CollectorKubernetesClusterRole.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CollectorTimeouts.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
