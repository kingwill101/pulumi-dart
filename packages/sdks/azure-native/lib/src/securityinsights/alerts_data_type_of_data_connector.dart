// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_connector_data_type_common.dart';

/// Alerts data type for data connectors.
class const AlertsDataTypeOfDataConnector({
  /// Alerts data type connection.
  required final pulumi.Input<DataConnectorDataTypeCommon> alerts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alerts':
          pulumi.Input.mapInputValue<
            DataConnectorDataTypeCommon,
            Map<String, dynamic>
          >(alerts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alerts: pulumi.decodeObjectInput(
        map['alerts'],
        DataConnectorDataTypeCommon.fromMap,
      ),
    );
  }
}
