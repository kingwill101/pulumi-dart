// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_replication_rule_destination.dart';

class const TableReplicationRule({
  /// Replication destination. See Destination below for more details.
  required final pulumi.Input<List<TableReplicationRuleDestination>>
  destinations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          pulumi.Input.mapInputValue<
            List<TableReplicationRuleDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  TableReplicationRuleDestination,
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
          TableReplicationRuleDestination.fromMap,
        ),
      ),
    );
  }
}
