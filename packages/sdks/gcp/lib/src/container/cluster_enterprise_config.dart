// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterEnterpriseConfig({
  /// The effective tier of the cluster.
  final pulumi.Input<String?>? clusterTier,

  /// (DEPRECATED) Sets the tier of the cluster. Available options include `STANDARD` and `ENTERPRISE`. Deprecated as GKE Enterprise features are now available without an Enterprise tier. See https://cloud.google.com/blog/products/containers-kubernetes/gke-gets-new-pricing-and-capabilities-on-10th-birthday for the announcement of this change.
  final pulumi.Input<String?>? desiredTier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterTier': ?clusterTier,
      'desiredTier': ?desiredTier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterTier: pulumi.decodeOptionalInput(
        map['clusterTier'],
        pulumi.decodeString,
      ),
      desiredTier: pulumi.decodeOptionalInput(
        map['desiredTier'],
        pulumi.decodeString,
      ),
    );
  }
}
