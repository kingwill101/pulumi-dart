// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BareMetalAdminClusterLoadBalancerBgpLbConfigLoadBalancerNodePoolConfigNodePoolConfigKubeletConfig({
  /// (Optional)
  final pulumi.Input<int?>? registryBurst,

  /// (Optional)
  final pulumi.Input<int?>? registryPullQps,

  /// (Optional)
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
