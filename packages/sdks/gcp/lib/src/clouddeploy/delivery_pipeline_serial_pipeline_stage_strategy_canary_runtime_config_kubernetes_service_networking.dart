// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfigKubernetesServiceNetworking({
  /// Required. Name of the Kubernetes Deployment whose traffic is managed by the specified Service.
  required final pulumi.Input<String> deployment,

  /// Optional. Whether to disable Pod overprovisioning. If Pod overprovisioning is disabled then Cloud Deploy will limit the number of total Pods used for the deployment strategy to the number of Pods the Deployment has on the cluster.
  final pulumi.Input<bool?>? disablePodOverprovisioning,

  /// Optional. The label to use when selecting Pods for the Deployment resource. This label must already be present in the Deployment.
  final pulumi.Input<String?>? podSelectorLabel,

  /// Required. Name of the Kubernetes Service.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployment': deployment,
      'disablePodOverprovisioning': ?disablePodOverprovisioning,
      'podSelectorLabel': ?podSelectorLabel,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployment: pulumi.decodeInput(map['deployment'], pulumi.decodeString),
      disablePodOverprovisioning: pulumi.decodeOptionalInput(
        map['disablePodOverprovisioning'],
        pulumi.decodeBool,
      ),
      podSelectorLabel: pulumi.decodeOptionalInput(
        map['podSelectorLabel'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
