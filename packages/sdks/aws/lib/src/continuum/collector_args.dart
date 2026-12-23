// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'collector_kubernetes_cluster_role.dart';
import 'collector_timeouts.dart';

/// {@template pulumi_continuum_collector_collector_args_doc}
/// The set of arguments for Collector.
/// {@endtemplate}
/// {@macro pulumi_continuum_collector_collector_args_doc}
class CollectorArgs {
  /// IAM role configuration that Continuum uses to read Kubernetes cluster context. See `kubernetesClusterRole` below.
  final pulumi.Input<CollectorKubernetesClusterRole?>? kubernetesClusterRole;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  final pulumi.Input<CollectorTimeouts?>? timeouts;
  /// Collector type. Valid values are `AWS_COLLECTOR`.
  final pulumi.Input<String?>? type;

  /// Creates a new [CollectorArgs].
  /// [kubernetesClusterRole] IAM role configuration that Continuum uses to read Kubernetes cluster context. See `kubernetesClusterRole` below.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [timeouts] Optional.
  /// [type] Collector type. Valid values are `AWS_COLLECTOR`.
  const CollectorArgs({
    this.kubernetesClusterRole,
    this.region,
    this.timeouts,
    this.type,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetesClusterRole': ?pulumi.Input.mapOptionalInputValue<CollectorKubernetesClusterRole, Map<String, dynamic>>(kubernetesClusterRole, (value) => value.toMap()),
      'region': ?region,
      'timeouts': ?pulumi.Input.mapOptionalInputValue<CollectorTimeouts, Map<String, dynamic>>(timeouts, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory CollectorArgs.fromMap(Map<String, dynamic> map) {
    return CollectorArgs(
      kubernetesClusterRole: (() { final guardedValue = map['kubernetesClusterRole']; if (guardedValue == null) return null; return pulumi.Input.fromValue(CollectorKubernetesClusterRole.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      timeouts: (() { final guardedValue = map['timeouts']; if (guardedValue == null) return null; return pulumi.Input.fromValue(CollectorTimeouts.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      type: (() { final guardedValue = map['type']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
