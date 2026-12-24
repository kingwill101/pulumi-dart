// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterNetworkProfileAdvancedNetworking({
  /// Is observability enabled? Defaults to `false`.
  final pulumi.Input<bool?>? observabilityEnabled,

  /// Is security enabled? Defaults to `false`. This can only be enabled (set to `true`) when `networkPlugin` is set to `azure` and `networkDataPlane` is set to `cilium`.
  final pulumi.Input<bool?>? securityEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'observabilityEnabled': ?observabilityEnabled,
      'securityEnabled': ?securityEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      observabilityEnabled: pulumi.decodeOptionalInput(
        map['observabilityEnabled'],
        pulumi.decodeBool,
      ),
      securityEnabled: pulumi.decodeOptionalInput(
        map['securityEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
