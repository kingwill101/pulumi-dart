// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_bucket_replication_rule_destination.dart';

class const TableBucketReplicationRule({
  /// Replication destination. See Destination below for more details.
  required final pulumi.Input<List<TableBucketReplicationRuleDestination>>
  destinations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          pulumi.Input.mapInputValue<
            List<TableBucketReplicationRuleDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  TableBucketReplicationRuleDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          TableBucketReplicationRuleDestination.fromMap,
        ),
      ),
    );
  }
}
