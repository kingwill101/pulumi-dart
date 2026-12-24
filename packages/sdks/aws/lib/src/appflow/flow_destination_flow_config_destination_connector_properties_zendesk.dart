// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_destination_flow_config_destination_connector_properties_zendesk_error_handling_config.dart';

class const FlowDestinationFlowConfigDestinationConnectorPropertiesZendesk({
  /// Settings that determine how Amazon AppFlow handles an error when placing data in the destination. See the `destination_flow_config.destination_connector_properties.zendesk.error_handling_config` Block for details.
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesZendeskErrorHandlingConfig?
  >?
  errorHandlingConfig,

  /// Name of the field that Amazon AppFlow uses as an ID when performing a write operation such as update or delete.
  final pulumi.Input<List<String>?>? idFieldNames,
  required final pulumi.Input<String> object_,

  /// Type of write operation to be performed in Zendesk. When the value is `UPSERT`, `idFieldNames` is required. Valid values are `INSERT`, `UPSERT`, `UPDATE`, and `DELETE`.
  final pulumi.Input<String?>? writeOperationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorHandlingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesZendeskErrorHandlingConfig,
            Map<String, dynamic>
          >(errorHandlingConfig, (value) => value.toMap()),
      'idFieldNames': ?idFieldNames,
      'object': object_,
      'writeOperationType': ?writeOperationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorHandlingConfig: pulumi.decodeOptionalObjectInput(
        map['errorHandlingConfig'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesZendeskErrorHandlingConfig
            .fromMap,
      ),
      idFieldNames: pulumi.decodeOptionalInput(
        map['idFieldNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      object_: pulumi.decodeInput(map['object'], pulumi.decodeString),
      writeOperationType: pulumi.decodeOptionalInput(
        map['writeOperationType'],
        pulumi.decodeString,
      ),
    );
  }
}
