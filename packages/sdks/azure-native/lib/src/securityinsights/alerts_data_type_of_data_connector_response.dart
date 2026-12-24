// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_connector_data_type_common_response.dart';

/// Alerts data type for data connectors.
class const AlertsDataTypeOfDataConnectorResponse({
  /// Alerts data type connection.
  required final pulumi.Input<DataConnectorDataTypeCommonResponse> alerts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alerts':
          pulumi.Input.mapInputValue<
            DataConnectorDataTypeCommonResponse,
            Map<String, dynamic>
          >(alerts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alerts: pulumi.decodeObjectInput(
        map['alerts'],
        DataConnectorDataTypeCommonResponse.fromMap,
      ),
    );
  }
}
