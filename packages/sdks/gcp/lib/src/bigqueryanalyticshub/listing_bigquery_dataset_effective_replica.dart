// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListingBigqueryDatasetEffectiveReplica({
  /// The name of the location this data exchange listing.
  final pulumi.Input<String?>? location,

  /// Output-only. Indicates that this replica is the primary replica.
  /// Possible values: PRIMARY_STATE_UNSPECIFIED, PRIMARY_REPLICA
  final pulumi.Input<String?>? primaryState,

  /// Output-only. Assigned by Analytics Hub based on real BigQuery replication state.
  /// Possible values: REPLICA_STATE_UNSPECIFIED, READY_TO_USE, UNAVAILABLE
  final pulumi.Input<String?>? replicaState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'primaryState': ?primaryState,
      'replicaState': ?replicaState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      primaryState: pulumi.decodeOptionalInput(
        map['primaryState'],
        pulumi.decodeString,
      ),
      replicaState: pulumi.decodeOptionalInput(
        map['replicaState'],
        pulumi.decodeString,
      ),
    );
  }
}
