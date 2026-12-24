// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information specifying an Anthos Cluster.
class const AnthosClusterResponse({
  /// Membership of the GKE Hub-registered cluster to which to apply the Skaffold configuration. Format is `projects/{project}/locations/{location}/memberships/{membership_name}`.
  required final pulumi.Input<String> membership,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'membership': membership};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      membership: pulumi.decodeInput(map['membership'], pulumi.decodeString),
    );
  }
}
