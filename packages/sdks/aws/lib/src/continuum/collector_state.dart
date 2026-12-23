// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'collector_kubernetes_cluster_role.dart';
import 'collector_timeouts.dart';

/// Input properties used for looking up and filtering Collector resources.
class CollectorState {
  /// ARN of the collector.
  final pulumi.Input<String?>? collectorArn;
  /// ID of the collector.
  final pulumi.Input<String?>? collectorId;
  /// ARN of the AWS Config recorder that the collector provisioned.
  final pulumi.Input<String?>? configRecorderArn;
  /// Time the collector was created.
  final pulumi.Input<String?>? createdAt;
  /// IAM role configuration that Continuum uses to read Kubernetes cluster context. See `kubernetesClusterRole` below.
  final pulumi.Input<CollectorKubernetesClusterRole?>? kubernetesClusterRole;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// Collector status: `ACTIVE` or `PENDING_DELETION`.
  final pulumi.Input<String?>? status;
  final pulumi.Input<CollectorTimeouts?>? timeouts;
  /// Collector type. Valid values are `AWS_COLLECTOR`.
  final pulumi.Input<String?>? type;
  /// Time the collector was last updated.
  final pulumi.Input<String?>? updatedAt;

  /// Creates a new [CollectorState].
  /// [collectorArn] ARN of the collector.
  /// [collectorId] ID of the collector.
  /// [configRecorderArn] ARN of the AWS Config recorder that the collector provisioned.
  /// [createdAt] Time the collector was created.
  /// [kubernetesClusterRole] IAM role configuration that Continuum uses to read Kubernetes cluster context. See `kubernetesClusterRole` below.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [status] Collector status: `ACTIVE` or `PENDING_DELETION`.
  /// [timeouts] Optional.
  /// [type] Collector type. Valid values are `AWS_COLLECTOR`.
  /// [updatedAt] Time the collector was last updated.
  const CollectorState({
    this.collectorArn,
    this.collectorId,
    this.configRecorderArn,
    this.createdAt,
    this.kubernetesClusterRole,
    this.region,
    this.status,
    this.timeouts,
    this.type,
    this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectorArn': ?collectorArn,
      'collectorId': ?collectorId,
      'configRecorderArn': ?configRecorderArn,
      'createdAt': ?createdAt,
      'kubernetesClusterRole': ?pulumi.Input.mapOptionalInputValue<CollectorKubernetesClusterRole, Map<String, dynamic>>(kubernetesClusterRole, (value) => value.toMap()),
      'region': ?region,
      'status': ?status,
      'timeouts': ?pulumi.Input.mapOptionalInputValue<CollectorTimeouts, Map<String, dynamic>>(timeouts, (value) => value.toMap()),
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory CollectorState.fromMap(Map<String, dynamic> map) {
    return CollectorState(
      collectorArn: (() { final guardedValue = map['collectorArn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      collectorId: (() { final guardedValue = map['collectorId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      configRecorderArn: (() { final guardedValue = map['configRecorderArn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      createdAt: (() { final guardedValue = map['createdAt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      kubernetesClusterRole: (() { final guardedValue = map['kubernetesClusterRole']; if (guardedValue == null) return null; return pulumi.Input.fromValue(CollectorKubernetesClusterRole.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      status: (() { final guardedValue = map['status']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      timeouts: (() { final guardedValue = map['timeouts']; if (guardedValue == null) return null; return pulumi.Input.fromValue(CollectorTimeouts.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      type: (() { final guardedValue = map['type']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      updatedAt: (() { final guardedValue = map['updatedAt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
