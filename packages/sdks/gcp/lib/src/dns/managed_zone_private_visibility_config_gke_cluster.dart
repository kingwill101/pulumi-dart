// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedZonePrivateVisibilityConfigGkeCluster({
  /// The resource name of the cluster to bind this ManagedZone to.
  /// This should be specified in the format like
  /// `projects/*/locations/*/clusters/*`
  required final pulumi.Input<String> gkeClusterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gkeClusterName': gkeClusterName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gkeClusterName: pulumi.decodeInput(
        map['gkeClusterName'],
        pulumi.decodeString,
      ),
    );
  }
}
