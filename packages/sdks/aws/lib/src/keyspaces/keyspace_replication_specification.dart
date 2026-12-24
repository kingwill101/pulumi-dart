// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KeyspaceReplicationSpecification({
  /// Replication regions. If `replicationStrategy` is `MULTI_REGION`, `regionList` requires the current Region and at least one additional AWS Region where the keyspace is going to be replicated in.
  final pulumi.Input<List<String>?>? regionLists,

  /// Replication strategy. Valid values: `SINGLE_REGION` and `MULTI_REGION`.
  final pulumi.Input<String?>? replicationStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'regionLists': ?regionLists,
      'replicationStrategy': ?replicationStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regionLists: pulumi.decodeOptionalInput(
        map['regionLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      replicationStrategy: pulumi.decodeOptionalInput(
        map['replicationStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
