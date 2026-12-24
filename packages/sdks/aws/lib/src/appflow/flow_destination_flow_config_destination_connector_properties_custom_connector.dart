// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_destination_flow_config_destination_connector_properties_custom_connector_error_handling_config.dart';

class const FlowDestinationFlowConfigDestinationConnectorPropertiesCustomConnector({
  final pulumi.Input<Map<String, String>?>? customProperties,
  required final pulumi.Input<String> entityName,

  /// Settings that determine how Amazon AppFlow handles an error when placing data in the destination. See the `destination_flow_config.destination_connector_properties.zendesk.error_handling_config` Block for details.
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesCustomConnectorErrorHandlingConfig?
  >?
  errorHandlingConfig,

  /// Name of the field that Amazon AppFlow uses as an ID when performing a write operation such as update or delete.
  final pulumi.Input<List<String>?>? idFieldNames,

  /// Type of write operation to be performed in Zendesk. When the value is `UPSERT`, `idFieldNames` is required. Valid values are `INSERT`, `UPSERT`, `UPDATE`, and `DELETE`.
  final pulumi.Input<String?>? writeOperationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customProperties': ?customProperties,
      'entityName': entityName,
      'errorHandlingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesCustomConnectorErrorHandlingConfig,
            Map<String, dynamic>
          >(errorHandlingConfig, (value) => value.toMap()),
      'idFieldNames': ?idFieldNames,
      'writeOperationType': ?writeOperationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customProperties: pulumi.decodeOptionalInput(
        map['customProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      entityName: pulumi.decodeInput(map['entityName'], pulumi.decodeString),
      errorHandlingConfig: pulumi.decodeOptionalObjectInput(
        map['errorHandlingConfig'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesCustomConnectorErrorHandlingConfig
            .fromMap,
      ),
      idFieldNames: pulumi.decodeOptionalInput(
        map['idFieldNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      writeOperationType: pulumi.decodeOptionalInput(
        map['writeOperationType'],
        pulumi.decodeString,
      ),
    );
  }
}
