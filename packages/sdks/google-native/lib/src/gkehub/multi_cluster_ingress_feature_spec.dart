// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// **Multi-cluster Ingress**: The configuration for the MultiClusterIngress feature.
class const MultiClusterIngressFeatureSpec({
  /// Fully-qualified Membership name which hosts the MultiClusterIngress CRD. Example: `projects/foo-proj/locations/global/memberships/bar`
  final pulumi.Input<String?>? configMembership,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'configMembership': ?configMembership};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configMembership: pulumi.decodeOptionalInput(
        map['configMembership'],
        pulumi.decodeString,
      ),
    );
  }
}
