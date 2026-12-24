// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_monitoring_data_response.dart';

/// Result data returned by listSqlMigrationServiceMonitoringData.
class const ListSqlMigrationServiceMonitoringDataResult({
  /// The name of Integration Runtime.
  final String? name,

  /// Integration Runtime node monitoring data.
  final List<NodeMonitoringDataResponse>? nodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'nodes': ?switch (nodes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NodeMonitoringDataResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodes: pulumi.decodeOptional(
        map['nodes'],
        (value) =>
            pulumi.decodeObjectList(value, NodeMonitoringDataResponse.fromMap),
      ),
    );
  }
}
