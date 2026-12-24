// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_destination_flow_config_destination_connector_properties.dart';

class const FlowDestinationFlowConfig({
  /// API version that the destination connector uses.
  final pulumi.Input<String?>? apiVersion,

  /// Name of the connector profile. Must be unique for each connector profile in the AWS account.
  final pulumi.Input<String?>? connectorProfileName,

  /// Type of connector, such as Salesforce, Amplitude, and so on. Valid values are `Salesforce`, `Singular`, `Slack`, `Redshift`, `S3`, `Marketo`, `Googleanalytics`, `Zendesk`, `Servicenow`, `Datadog`, `Trendmicro`, `Snowflake`, `Dynatrace`, `Infornexus`, `Amplitude`, `Veeva`, `EventBridge`, `LookoutMetrics`, `Upsolver`, `Honeycode`, `CustomerProfiles`, `SAPOData`, and `CustomConnector`.
  required final pulumi.Input<String> connectorType,

  /// Information required to query a particular connector. See the `destination_flow_config.destination_connector_properties` Block for details.
  required final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorProperties
  >
  destinationConnectorProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': ?apiVersion,
      'connectorProfileName': ?connectorProfileName,
      'connectorType': connectorType,
      'destinationConnectorProperties':
          pulumi.Input.mapInputValue<
            FlowDestinationFlowConfigDestinationConnectorProperties,
            Map<String, dynamic>
          >(destinationConnectorProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      connectorProfileName: pulumi.decodeOptionalInput(
        map['connectorProfileName'],
        pulumi.decodeString,
      ),
      connectorType: pulumi.decodeInput(
        map['connectorType'],
        pulumi.decodeString,
      ),
      destinationConnectorProperties: pulumi.decodeObjectInput(
        map['destinationConnectorProperties'],
        FlowDestinationFlowConfigDestinationConnectorProperties.fromMap,
      ),
    );
  }
}
