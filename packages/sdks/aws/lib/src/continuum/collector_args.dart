// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'collector_kubernetes_cluster_role.dart';
import 'collector_timeouts.dart';

/// {@template pulumi_continuum_collector_collector_args_doc}
/// The set of arguments for Collector.
/// {@endtemplate}
/// {@macro pulumi_continuum_collector_collector_args_doc}
class const CollectorArgs({
  /// IAM role configuration that Continuum uses to read Kubernetes cluster context. See `kubernetesClusterRole` below.
  final pulumi.Input<CollectorKubernetesClusterRole?>? kubernetesClusterRole,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<CollectorTimeouts?>? timeouts,

  /// Collector type. Valid values are `AWS_COLLECTOR`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetesClusterRole':
          ?pulumi.Input.mapOptionalInputValue<
            CollectorKubernetesClusterRole,
            Map<String, dynamic>
          >(kubernetesClusterRole, (value) => value.toMap()),
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CollectorTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubernetesClusterRole: pulumi.decodeOptionalObjectInput(
        map['kubernetesClusterRole'],
        CollectorKubernetesClusterRole.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CollectorTimeouts.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
