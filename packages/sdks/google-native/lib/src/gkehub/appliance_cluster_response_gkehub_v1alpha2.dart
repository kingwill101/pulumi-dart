// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ApplianceCluster contains information specific to GDC Edge Appliance Clusters.
class const ApplianceClusterResponseGkehubV1alpha2({
  /// Immutable. Self-link of the Google Cloud resource for the Appliance Cluster. For example: //transferappliance.googleapis.com/projects/my-project/locations/us-west1-a/appliances/my-appliance
  required final pulumi.Input<String> resourceLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceLink': resourceLink};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceLink: pulumi.decodeInput(
        map['resourceLink'],
        pulumi.decodeString,
      ),
    );
  }
}
