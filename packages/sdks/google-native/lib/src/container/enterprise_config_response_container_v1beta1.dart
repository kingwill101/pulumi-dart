// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// EnterpriseConfig is the cluster enterprise configuration.
class const EnterpriseConfigResponseContainerV1beta1({
  /// [Output only] cluster_tier specifies the premium tier of the cluster.
  required final pulumi.Input<String> clusterTier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clusterTier': clusterTier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterTier: pulumi.decodeInput(map['clusterTier'], pulumi.decodeString),
    );
  }
}
