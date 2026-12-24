// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BareMetalClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfigNodePoolConfigKubeletConfig({
  /// The maximum size of bursty pulls, temporarily allows pulls to burst to this
  /// number, while still not exceeding registry_pull_qps.
  /// The value must not be a negative number.
  /// Updating this field may impact scalability by changing the amount of
  /// traffic produced by image pulls.
  /// Defaults to 10.
  final pulumi.Input<int?>? registryBurst,

  /// The limit of registry pulls per second.
  /// Setting this value to 0 means no limit.
  /// Updating this field may impact scalability by changing the amount of
  /// traffic produced by image pulls.
  /// Defaults to 5.
  final pulumi.Input<int?>? registryPullQps,

  /// Prevents the Kubelet from pulling multiple images at a time.
  /// We recommend *not* changing the default value on nodes that run docker
  /// daemon with version  &lt; 1.9 or an Another Union File System (Aufs) storage
  /// backend. Issue https://github.com/kubernetes/kubernetes/issues/10959 has
  /// more details.
  final pulumi.Input<bool?>? serializeImagePullsDisabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'registryBurst': ?registryBurst,
      'registryPullQps': ?registryPullQps,
      'serializeImagePullsDisabled': ?serializeImagePullsDisabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      registryBurst: pulumi.decodeOptionalInput(
        map['registryBurst'],
        pulumi.decodeInt,
      ),
      registryPullQps: pulumi.decodeOptionalInput(
        map['registryPullQps'],
        pulumi.decodeInt,
      ),
      serializeImagePullsDisabled: pulumi.decodeOptionalInput(
        map['serializeImagePullsDisabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
