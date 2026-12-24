// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_destination_flow_config_destination_connector_properties_sapo_data_error_handling_config.dart';
import 'flow_destination_flow_config_destination_connector_properties_sapo_data_success_response_handling_config.dart';

class const FlowDestinationFlowConfigDestinationConnectorPropertiesSapoData({
  /// Settings that determine how Amazon AppFlow handles an error when placing data in the destination. See the `destination_flow_config.destination_connector_properties.zendesk.error_handling_config` Block for details.
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesSapoDataErrorHandlingConfig?
  >?
  errorHandlingConfig,

  /// Name of the field that Amazon AppFlow uses as an ID when performing a write operation such as update or delete.
  final pulumi.Input<List<String>?>? idFieldNames,
  required final pulumi.Input<String> objectPath,

  /// Settings that determine how Amazon AppFlow handles the success response it gets from the connector after placing data. See the `destination_flow_config.destination_connector_properties.sapo_data.success_response_handling_config` Block for details.
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesSapoDataSuccessResponseHandlingConfig?
  >?
  successResponseHandlingConfig,

  /// Type of write operation to be performed in Zendesk. When the value is `UPSERT`, `idFieldNames` is required. Valid values are `INSERT`, `UPSERT`, `UPDATE`, and `DELETE`.
  final pulumi.Input<String?>? writeOperationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorHandlingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesSapoDataErrorHandlingConfig,
            Map<String, dynamic>
          >(errorHandlingConfig, (value) => value.toMap()),
      'idFieldNames': ?idFieldNames,
      'objectPath': objectPath,
      'successResponseHandlingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesSapoDataSuccessResponseHandlingConfig,
            Map<String, dynamic>
          >(successResponseHandlingConfig, (value) => value.toMap()),
      'writeOperationType': ?writeOperationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorHandlingConfig: pulumi.decodeOptionalObjectInput(
        map['errorHandlingConfig'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesSapoDataErrorHandlingConfig
            .fromMap,
      ),
      idFieldNames: pulumi.decodeOptionalInput(
        map['idFieldNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      objectPath: pulumi.decodeInput(map['objectPath'], pulumi.decodeString),
      successResponseHandlingConfig: pulumi.decodeOptionalObjectInput(
        map['successResponseHandlingConfig'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesSapoDataSuccessResponseHandlingConfig
            .fromMap,
      ),
      writeOperationType: pulumi.decodeOptionalInput(
        map['writeOperationType'],
        pulumi.decodeString,
      ),
    );
  }
}
