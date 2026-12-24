// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_profile_connector_profile_config_connector_profile_properties_custom_connector.dart';
import 'connector_profile_connector_profile_config_connector_profile_properties_datadog.dart';
import 'connector_profile_connector_profile_config_connector_profile_properties_dynatrace.dart';
import 'connector_profile_connector_profile_config_connector_profile_properties_infor_nexus.dart';
import 'connector_profile_connector_profile_config_connector_profile_properties_marketo.dart';
import 'connector_profile_connector_profile_config_connector_profile_properties_redshift.dart';
import 'connector_profile_connector_profile_config_connector_profile_properties_salesforce.dart';
import 'connector_profile_connector_profile_config_connector_profile_properties_sapo_data.dart';
import 'connector_profile_connector_profile_config_connector_profile_properties_service_now.dart';
import 'connector_profile_connector_profile_config_connector_profile_properties_slack.dart';
import 'connector_profile_connector_profile_config_connector_profile_properties_snowflake.dart';
import 'connector_profile_connector_profile_config_connector_profile_properties_veeva.dart';
import 'connector_profile_connector_profile_config_connector_profile_properties_zendesk.dart';

class const ConnectorProfileConnectorProfileConfigConnectorProfileProperties({
  /// Connector-specific credentials required when using Amplitude. See `connector_profile_config.connector_profile_credentials.amplitude` Block for details.
  final pulumi.Input<Map<String, dynamic>?>? amplitude,

  /// Connector-specific profile properties required when using the custom connector. See `connector_profile_config.connector_profile_properties.custom_connector` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesCustomConnector?
  >?
  customConnector,

  /// Connector-specific properties required when using Datadog. See `connector_profile_config.connector_profile_properties.datadog` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesDatadog?
  >?
  datadog,

  /// Connector-specific properties required when using Dynatrace. See `connector_profile_config.connector_profile_properties.dynatrace` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesDynatrace?
  >?
  dynatrace,

  /// Connector-specific credentials required when using Google Analytics. See `connector_profile_config.connector_profile_credentials.google_analytics` Block for details.
  final pulumi.Input<Map<String, dynamic>?>? googleAnalytics,

  /// Connector-specific credentials required when using Amazon Honeycode. See `connector_profile_config.connector_profile_credentials.honeycode` Block for details.
  final pulumi.Input<Map<String, dynamic>?>? honeycode,

  /// Connector-specific properties required when using Infor Nexus. See `connector_profile_config.connector_profile_properties.infor_nexus` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesInforNexus?
  >?
  inforNexus,

  /// Connector-specific properties required when using Marketo. See `connector_profile_config.connector_profile_properties.marketo` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesMarketo?
  >?
  marketo,

  /// Connector-specific properties required when using Amazon Redshift. See `connector_profile_config.connector_profile_properties.redshift` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesRedshift?
  >?
  redshift,

  /// Connector-specific properties required when using Salesforce. See `connector_profile_config.connector_profile_properties.salesforce` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSalesforce?
  >?
  salesforce,

  /// Connector-specific properties required when using SAPOData. See `connector_profile_config.connector_profile_properties.sapo_data` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSapoData?
  >?
  sapoData,

  /// Connector-specific properties required when using ServiceNow. See `connector_profile_config.connector_profile_properties.service_now` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesServiceNow?
  >?
  serviceNow,

  /// Connector-specific credentials required when using Singular. See `connector_profile_config.connector_profile_credentials.singular` Block for details.
  final pulumi.Input<Map<String, dynamic>?>? singular,

  /// Connector-specific properties required when using Slack. See `connector_profile_config.connector_profile_properties.slack` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSlack?
  >?
  slack,

  /// Connector-specific properties required when using Snowflake. See `connector_profile_config.connector_profile_properties.snowflake` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSnowflake?
  >?
  snowflake,

  /// Connector-specific credentials required when using Trend Micro. See `connector_profile_config.connector_profile_credentials.trendmicro` Block for details.
  final pulumi.Input<Map<String, dynamic>?>? trendmicro,

  /// Connector-specific properties required when using Veeva. See `connector_profile_config.connector_profile_properties.veeva` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesVeeva?
  >?
  veeva,

  /// Connector-specific properties required when using Zendesk. See `connector_profile_config.connector_profile_properties.zendesk` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesZendesk?
  >?
  zendesk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amplitude': ?amplitude,
      'customConnector':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesCustomConnector,
            Map<String, dynamic>
          >(customConnector, (value) => value.toMap()),
      'datadog':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesDatadog,
            Map<String, dynamic>
          >(datadog, (value) => value.toMap()),
      'dynatrace':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesDynatrace,
            Map<String, dynamic>
          >(dynatrace, (value) => value.toMap()),
      'googleAnalytics': ?googleAnalytics,
      'honeycode': ?honeycode,
      'inforNexus':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesInforNexus,
            Map<String, dynamic>
          >(inforNexus, (value) => value.toMap()),
      'marketo':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesMarketo,
            Map<String, dynamic>
          >(marketo, (value) => value.toMap()),
      'redshift':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesRedshift,
            Map<String, dynamic>
          >(redshift, (value) => value.toMap()),
      'salesforce':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSalesforce,
            Map<String, dynamic>
          >(salesforce, (value) => value.toMap()),
      'sapoData':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSapoData,
            Map<String, dynamic>
          >(sapoData, (value) => value.toMap()),
      'serviceNow':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesServiceNow,
            Map<String, dynamic>
          >(serviceNow, (value) => value.toMap()),
      'singular': ?singular,
      'slack':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSlack,
            Map<String, dynamic>
          >(slack, (value) => value.toMap()),
      'snowflake':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSnowflake,
            Map<String, dynamic>
          >(snowflake, (value) => value.toMap()),
      'trendmicro': ?trendmicro,
      'veeva':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesVeeva,
            Map<String, dynamic>
          >(veeva, (value) => value.toMap()),
      'zendesk':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesZendesk,
            Map<String, dynamic>
          >(zendesk, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amplitude: pulumi.decodeOptionalInput(
        map['amplitude'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      customConnector: pulumi.decodeOptionalObjectInput(
        map['customConnector'],
        ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesCustomConnector
            .fromMap,
      ),
      datadog: pulumi.decodeOptionalObjectInput(
        map['datadog'],
        ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesDatadog
            .fromMap,
      ),
      dynatrace: pulumi.decodeOptionalObjectInput(
        map['dynatrace'],
        ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesDynatrace
            .fromMap,
      ),
      googleAnalytics: pulumi.decodeOptionalInput(
        map['googleAnalytics'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      honeycode: pulumi.decodeOptionalInput(
        map['honeycode'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      inforNexus: pulumi.decodeOptionalObjectInput(
        map['inforNexus'],
        ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesInforNexus
            .fromMap,
      ),
      marketo: pulumi.decodeOptionalObjectInput(
        map['marketo'],
        ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesMarketo
            .fromMap,
      ),
      redshift: pulumi.decodeOptionalObjectInput(
        map['redshift'],
        ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesRedshift
            .fromMap,
      ),
      salesforce: pulumi.decodeOptionalObjectInput(
        map['salesforce'],
        ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSalesforce
            .fromMap,
      ),
      sapoData: pulumi.decodeOptionalObjectInput(
        map['sapoData'],
        ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSapoData
            .fromMap,
      ),
      serviceNow: pulumi.decodeOptionalObjectInput(
        map['serviceNow'],
        ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesServiceNow
            .fromMap,
      ),
      singular: pulumi.decodeOptionalInput(
        map['singular'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      slack: pulumi.decodeOptionalObjectInput(
        map['slack'],
        ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSlack
            .fromMap,
      ),
      snowflake: pulumi.decodeOptionalObjectInput(
        map['snowflake'],
        ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSnowflake
            .fromMap,
      ),
      trendmicro: pulumi.decodeOptionalInput(
        map['trendmicro'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      veeva: pulumi.decodeOptionalObjectInput(
        map['veeva'],
        ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesVeeva
            .fromMap,
      ),
      zendesk: pulumi.decodeOptionalObjectInput(
        map['zendesk'],
        ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesZendesk
            .fromMap,
      ),
    );
  }
}
