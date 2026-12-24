// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'buildx_builder_kubernetes_limits.dart';
import 'buildx_builder_kubernetes_qemu.dart';
import 'buildx_builder_kubernetes_requests.dart';

class const BuildxBuilderKubernetes({
  /// Sets additional annotations on the deployments and pods.
  final pulumi.Input<String?>? annotations,

  /// Automatically load images to the Docker Engine image store. Defaults to `false`
  final pulumi.Input<bool?>? defaultLoad,

  /// Sets the image to use for running BuildKit.
  final pulumi.Input<String?>? image,

  /// Sets additional labels on the deployments and pods.
  final pulumi.Input<String?>? labels,

  /// Resource limits for CPU, memory, and ephemeral storage.
  final pulumi.Input<BuildxBuilderKubernetesLimits?>? limits,

  /// Load-balancing strategy (sticky or random).
  final pulumi.Input<String?>? loadbalance,

  /// Sets the Kubernetes namespace.
  final pulumi.Input<String?>? namespace,

  /// Sets the pod's nodeSelector label(s).
  final pulumi.Input<String?>? nodeselector,

  /// QEMU emulation configuration.
  final pulumi.Input<BuildxBuilderKubernetesQemu?>? qemu,

  /// Sets the number of Pod replicas to create.
  final pulumi.Input<int?>? replicas,

  /// Resource requests for CPU, memory, and ephemeral storage.
  final pulumi.Input<BuildxBuilderKubernetesRequests?>? requests,

  /// Run the container as a non-root user.
  final pulumi.Input<bool?>? rootless,

  /// Sets the scheduler responsible for scheduling the pod.
  final pulumi.Input<String?>? schedulername,

  /// Sets the pod's serviceAccountName.
  final pulumi.Input<String?>? serviceaccount,

  /// Set the timeout limit for pod provisioning.
  final pulumi.Input<String?>? timeout,

  /// Configures the pod's taint toleration.
  final pulumi.Input<String?>? tolerations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'defaultLoad': ?defaultLoad,
      'image': ?image,
      'labels': ?labels,
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            BuildxBuilderKubernetesLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'loadbalance': ?loadbalance,
      'namespace': ?namespace,
      'nodeselector': ?nodeselector,
      'qemu':
          ?pulumi.Input.mapOptionalInputValue<
            BuildxBuilderKubernetesQemu,
            Map<String, dynamic>
          >(qemu, (value) => value.toMap()),
      'replicas': ?replicas,
      'requests':
          ?pulumi.Input.mapOptionalInputValue<
            BuildxBuilderKubernetesRequests,
            Map<String, dynamic>
          >(requests, (value) => value.toMap()),
      'rootless': ?rootless,
      'schedulername': ?schedulername,
      'serviceaccount': ?serviceaccount,
      'timeout': ?timeout,
      'tolerations': ?tolerations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        pulumi.decodeString,
      ),
      defaultLoad: pulumi.decodeOptionalInput(
        map['defaultLoad'],
        pulumi.decodeBool,
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(map['labels'], pulumi.decodeString),
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        BuildxBuilderKubernetesLimits.fromMap,
      ),
      loadbalance: pulumi.decodeOptionalInput(
        map['loadbalance'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      nodeselector: pulumi.decodeOptionalInput(
        map['nodeselector'],
        pulumi.decodeString,
      ),
      qemu: pulumi.decodeOptionalObjectInput(
        map['qemu'],
        BuildxBuilderKubernetesQemu.fromMap,
      ),
      replicas: pulumi.decodeOptionalInput(map['replicas'], pulumi.decodeInt),
      requests: pulumi.decodeOptionalObjectInput(
        map['requests'],
        BuildxBuilderKubernetesRequests.fromMap,
      ),
      rootless: pulumi.decodeOptionalInput(map['rootless'], pulumi.decodeBool),
      schedulername: pulumi.decodeOptionalInput(
        map['schedulername'],
        pulumi.decodeString,
      ),
      serviceaccount: pulumi.decodeOptionalInput(
        map['serviceaccount'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
      tolerations: pulumi.decodeOptionalInput(
        map['tolerations'],
        pulumi.decodeString,
      ),
    );
  }
}
