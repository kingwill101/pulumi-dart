// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// EdgeCluster contains information specific to Google Edge Clusters.
class const EdgeClusterGkehubV1alpha2({
  /// Immutable. Self-link of the Google Cloud resource for the Edge Cluster. For example: //edgecontainer.googleapis.com/projects/my-project/locations/us-west1-a/clusters/my-cluster
  final pulumi.Input<String?>? resourceLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceLink': ?resourceLink};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceLink: pulumi.decodeOptionalInput(
        map['resourceLink'],
        pulumi.decodeString,
      ),
    );
  }
}
