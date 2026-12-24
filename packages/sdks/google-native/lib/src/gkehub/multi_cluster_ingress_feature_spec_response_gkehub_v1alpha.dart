// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// **Multi-cluster Ingress**: The configuration for the MultiClusterIngress feature.
class const MultiClusterIngressFeatureSpecResponseGkehubV1alpha({
  /// Deprecated: This field will be ignored and should not be set. Customer's billing structure.
  required final pulumi.Input<String> billing,

  /// Fully-qualified Membership name which hosts the MultiClusterIngress CRD. Example: `projects/foo-proj/locations/global/memberships/bar`
  required final pulumi.Input<String> configMembership,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billing': billing,
      'configMembership': configMembership,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billing: pulumi.decodeInput(map['billing'], pulumi.decodeString),
      configMembership: pulumi.decodeInput(
        map['configMembership'],
        pulumi.decodeString,
      ),
    );
  }
}
