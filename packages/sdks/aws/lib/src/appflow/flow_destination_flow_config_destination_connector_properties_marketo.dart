// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_destination_flow_config_destination_connector_properties_marketo_error_handling_config.dart';

class const FlowDestinationFlowConfigDestinationConnectorPropertiesMarketo({
  /// Settings that determine how Amazon AppFlow handles an error when placing data in the destination. See the `destination_flow_config.destination_connector_properties.zendesk.error_handling_config` Block for details.
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesMarketoErrorHandlingConfig?
  >?
  errorHandlingConfig,
  required final pulumi.Input<String> object_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorHandlingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesMarketoErrorHandlingConfig,
            Map<String, dynamic>
          >(errorHandlingConfig, (value) => value.toMap()),
      'object': object_,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorHandlingConfig: pulumi.decodeOptionalObjectInput(
        map['errorHandlingConfig'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesMarketoErrorHandlingConfig
            .fromMap,
      ),
      object_: pulumi.decodeInput(map['object'], pulumi.decodeString),
    );
  }
}
