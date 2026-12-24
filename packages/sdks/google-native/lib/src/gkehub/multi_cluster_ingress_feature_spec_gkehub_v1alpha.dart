// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multi_cluster_ingress_feature_spec_billing.dart';

/// **Multi-cluster Ingress**: The configuration for the MultiClusterIngress feature.
class const MultiClusterIngressFeatureSpecGkehubV1alpha({
  /// Deprecated: This field will be ignored and should not be set. Customer's billing structure.
  final pulumi.Input<MultiClusterIngressFeatureSpecBilling?>? billing,

  /// Fully-qualified Membership name which hosts the MultiClusterIngress CRD. Example: `projects/foo-proj/locations/global/memberships/bar`
  final pulumi.Input<String?>? configMembership,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billing':
          ?pulumi.Input.mapOptionalInputValue<
            MultiClusterIngressFeatureSpecBilling,
            String
          >(billing, (value) => value.wireValue),
      'configMembership': ?configMembership,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billing: pulumi.decodeEnumOptionalInput(
        map['billing'],
        MultiClusterIngressFeatureSpecBilling.fromValue,
      ),
      configMembership: pulumi.decodeOptionalInput(
        map['configMembership'],
        pulumi.decodeString,
      ),
    );
  }
}
