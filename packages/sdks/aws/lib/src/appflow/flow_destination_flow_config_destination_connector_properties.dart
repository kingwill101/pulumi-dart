// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_destination_flow_config_destination_connector_properties_custom_connector.dart';
import 'flow_destination_flow_config_destination_connector_properties_customer_profiles.dart';
import 'flow_destination_flow_config_destination_connector_properties_event_bridge.dart';
import 'flow_destination_flow_config_destination_connector_properties_honeycode.dart';
import 'flow_destination_flow_config_destination_connector_properties_marketo.dart';
import 'flow_destination_flow_config_destination_connector_properties_redshift.dart';
import 'flow_destination_flow_config_destination_connector_properties_s3.dart';
import 'flow_destination_flow_config_destination_connector_properties_salesforce.dart';
import 'flow_destination_flow_config_destination_connector_properties_sapo_data.dart';
import 'flow_destination_flow_config_destination_connector_properties_snowflake.dart';
import 'flow_destination_flow_config_destination_connector_properties_upsolver.dart';
import 'flow_destination_flow_config_destination_connector_properties_zendesk.dart';

class const FlowDestinationFlowConfigDestinationConnectorProperties({
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesCustomConnector?
  >?
  customConnector,

  /// Properties required to query Amazon Connect Customer Profiles. See the `destination_flow_config.destination_connector_properties.customer_profiles` Block for details.
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesCustomerProfiles?
  >?
  customerProfiles,

  /// Properties required to query Amazon EventBridge. See the `destination_flow_config.destination_connector_properties.event_bridge` Block for details.
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesEventBridge?
  >?
  eventBridge,

  /// Properties required to query Amazon Honeycode. See the `destination_flow_config.destination_connector_properties.honeycode` Block for details.
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesHoneycode?
  >?
  honeycode,
  final pulumi.Input<Map<String, dynamic>?>? lookoutMetrics,
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesMarketo?
  >?
  marketo,

  /// Properties required to query Amazon Redshift. See the `destination_flow_config.destination_connector_properties.redshift` Block for details.
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesRedshift?
  >?
  redshift,
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesS3?
  >?
  s3,
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesSalesforce?
  >?
  salesforce,
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesSapoData?
  >?
  sapoData,

  /// Properties required to query Snowflake. See the `destination_flow_config.destination_connector_properties.snowflake` Block for details.
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesSnowflake?
  >?
  snowflake,

  /// Properties required to query Upsolver. See the `destination_flow_config.destination_connector_properties.upsolver` Block for details.
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesUpsolver?
  >?
  upsolver,
  final pulumi.Input<
    FlowDestinationFlowConfigDestinationConnectorPropertiesZendesk?
  >?
  zendesk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customConnector':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesCustomConnector,
            Map<String, dynamic>
          >(customConnector, (value) => value.toMap()),
      'customerProfiles':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesCustomerProfiles,
            Map<String, dynamic>
          >(customerProfiles, (value) => value.toMap()),
      'eventBridge':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesEventBridge,
            Map<String, dynamic>
          >(eventBridge, (value) => value.toMap()),
      'honeycode':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesHoneycode,
            Map<String, dynamic>
          >(honeycode, (value) => value.toMap()),
      'lookoutMetrics': ?lookoutMetrics,
      'marketo':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesMarketo,
            Map<String, dynamic>
          >(marketo, (value) => value.toMap()),
      'redshift':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesRedshift,
            Map<String, dynamic>
          >(redshift, (value) => value.toMap()),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
      'salesforce':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesSalesforce,
            Map<String, dynamic>
          >(salesforce, (value) => value.toMap()),
      'sapoData':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesSapoData,
            Map<String, dynamic>
          >(sapoData, (value) => value.toMap()),
      'snowflake':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesSnowflake,
            Map<String, dynamic>
          >(snowflake, (value) => value.toMap()),
      'upsolver':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesUpsolver,
            Map<String, dynamic>
          >(upsolver, (value) => value.toMap()),
      'zendesk':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDestinationFlowConfigDestinationConnectorPropertiesZendesk,
            Map<String, dynamic>
          >(zendesk, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customConnector: pulumi.decodeOptionalObjectInput(
        map['customConnector'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesCustomConnector
            .fromMap,
      ),
      customerProfiles: pulumi.decodeOptionalObjectInput(
        map['customerProfiles'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesCustomerProfiles
            .fromMap,
      ),
      eventBridge: pulumi.decodeOptionalObjectInput(
        map['eventBridge'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesEventBridge
            .fromMap,
      ),
      honeycode: pulumi.decodeOptionalObjectInput(
        map['honeycode'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesHoneycode
            .fromMap,
      ),
      lookoutMetrics: pulumi.decodeOptionalInput(
        map['lookoutMetrics'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      marketo: pulumi.decodeOptionalObjectInput(
        map['marketo'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesMarketo.fromMap,
      ),
      redshift: pulumi.decodeOptionalObjectInput(
        map['redshift'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesRedshift.fromMap,
      ),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesS3.fromMap,
      ),
      salesforce: pulumi.decodeOptionalObjectInput(
        map['salesforce'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesSalesforce
            .fromMap,
      ),
      sapoData: pulumi.decodeOptionalObjectInput(
        map['sapoData'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesSapoData.fromMap,
      ),
      snowflake: pulumi.decodeOptionalObjectInput(
        map['snowflake'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesSnowflake
            .fromMap,
      ),
      upsolver: pulumi.decodeOptionalObjectInput(
        map['upsolver'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesUpsolver.fromMap,
      ),
      zendesk: pulumi.decodeOptionalObjectInput(
        map['zendesk'],
        FlowDestinationFlowConfigDestinationConnectorPropertiesZendesk.fromMap,
      ),
    );
  }
}
