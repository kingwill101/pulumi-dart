// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_connector_data_type_common.dart';

/// The available data types for MCAS (Microsoft Cloud App Security) data connector.
class const MCASDataConnectorDataTypes({
  /// Alerts data type connection.
  required final pulumi.Input<DataConnectorDataTypeCommon> alerts,

  /// Discovery log data type connection.
  final pulumi.Input<DataConnectorDataTypeCommon?>? discoveryLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alerts':
          pulumi.Input.mapInputValue<
            DataConnectorDataTypeCommon,
            Map<String, dynamic>
          >(alerts, (value) => value.toMap()),
      'discoveryLogs':
          ?pulumi.Input.mapOptionalInputValue<
            DataConnectorDataTypeCommon,
            Map<String, dynamic>
          >(discoveryLogs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alerts: pulumi.decodeObjectInput(
        map['alerts'],
        DataConnectorDataTypeCommon.fromMap,
      ),
      discoveryLogs: pulumi.decodeOptionalObjectInput(
        map['discoveryLogs'],
        DataConnectorDataTypeCommon.fromMap,
      ),
    );
  }
}
