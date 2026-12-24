// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterFleet({
  /// Full resource name of the registered fleet membership of the cluster.
  required final pulumi.Input<String> membership,

  /// Short name of the fleet membership, for example "member-1".
  required final pulumi.Input<String> membershipId,

  /// Location of the fleet membership, for example "us-central1".
  required final pulumi.Input<String> membershipLocation,

  /// The type of the cluster's fleet membership.
  required final pulumi.Input<String> membershipType,

  /// Whether the cluster has been registered via the fleet API.
  required final pulumi.Input<bool> preRegistered,

  /// The project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'membership': membership,
      'membershipId': membershipId,
      'membershipLocation': membershipLocation,
      'membershipType': membershipType,
      'preRegistered': preRegistered,
      'project': project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      membership: pulumi.decodeInput(map['membership'], pulumi.decodeString),
      membershipId: pulumi.decodeInput(
        map['membershipId'],
        pulumi.decodeString,
      ),
      membershipLocation: pulumi.decodeInput(
        map['membershipLocation'],
        pulumi.decodeString,
      ),
      membershipType: pulumi.decodeInput(
        map['membershipType'],
        pulumi.decodeString,
      ),
      preRegistered: pulumi.decodeInput(
        map['preRegistered'],
        pulumi.decodeBool,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
