// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterControlPlaneLocal({
  /// Only machines matching this filter will be allowed to host control
  /// plane nodes. The filtering language accepts strings like "name=&lt;name&gt;",
  /// and is documented here: [AIP-160](https://google.aip.dev/160).
  final pulumi.Input<String?>? machineFilter,

  /// The number of nodes to serve as replicas of the Control Plane.
  /// Only 1 and 3 are supported.
  final pulumi.Input<int?>? nodeCount,

  /// Name of the Google Distributed Cloud Edge zones where this node pool
  /// will be created. For example: `us-central1-edge-customer-a`.
  final pulumi.Input<String?>? nodeLocation,

  /// Policy configuration about how user applications are deployed.
  /// Possible values are: `SHARED_DEPLOYMENT_POLICY_UNSPECIFIED`, `ALLOWED`, `DISALLOWED`.
  final pulumi.Input<String?>? sharedDeploymentPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'machineFilter': ?machineFilter,
      'nodeCount': ?nodeCount,
      'nodeLocation': ?nodeLocation,
      'sharedDeploymentPolicy': ?sharedDeploymentPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      machineFilter: pulumi.decodeOptionalInput(
        map['machineFilter'],
        pulumi.decodeString,
      ),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      nodeLocation: pulumi.decodeOptionalInput(
        map['nodeLocation'],
        pulumi.decodeString,
      ),
      sharedDeploymentPolicy: pulumi.decodeOptionalInput(
        map['sharedDeploymentPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
