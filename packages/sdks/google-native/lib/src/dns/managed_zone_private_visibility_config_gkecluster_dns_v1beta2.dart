// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedZonePrivateVisibilityConfigGKEClusterDnsV1beta2({
  /// The resource name of the cluster to bind this ManagedZone to. This should be specified in the format like: projects/*/locations/*/clusters/*. This is referenced from GKE projects.locations.clusters.get API: https://cloud.google.com/kubernetes-engine/docs/reference/rest/v1/projects.locations.clusters/get
  final pulumi.Input<String?>? gkeClusterName,
  final pulumi.Input<String?>? kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gkeClusterName': ?gkeClusterName, 'kind': ?kind};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gkeClusterName: pulumi.decodeOptionalInput(
        map['gkeClusterName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
    );
  }
}
