// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_profile_connector_profile_config_connector_profile_credentials_amplitude.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_custom_connector.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_datadog.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_dynatrace.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_google_analytics.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_honeycode.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_infor_nexus.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_marketo.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_redshift.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_salesforce.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_sapo_data.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_service_now.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_singular.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_slack.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_snowflake.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_trendmicro.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_veeva.dart';
import 'connector_profile_connector_profile_config_connector_profile_credentials_zendesk.dart';

class const ConnectorProfileConnectorProfileConfigConnectorProfileCredentials({
  /// Connector-specific credentials required when using Amplitude. See `connector_profile_config.connector_profile_credentials.amplitude` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsAmplitude?
  >?
  amplitude,

  /// Connector-specific profile credentials required when using the custom connector. See `connector_profile_config.connector_profile_credentials.custom_connector` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsCustomConnector?
  >?
  customConnector,

  /// Connector-specific credentials required when using Datadog. See `connector_profile_config.connector_profile_credentials.datadog` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsDatadog?
  >?
  datadog,

  /// Connector-specific credentials required when using Dynatrace. See `connector_profile_config.connector_profile_credentials.dynatrace` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsDynatrace?
  >?
  dynatrace,

  /// Connector-specific credentials required when using Google Analytics. See `connector_profile_config.connector_profile_credentials.google_analytics` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsGoogleAnalytics?
  >?
  googleAnalytics,

  /// Connector-specific credentials required when using Amazon Honeycode. See `connector_profile_config.connector_profile_credentials.honeycode` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsHoneycode?
  >?
  honeycode,

  /// Connector-specific credentials required when using Infor Nexus. See `connector_profile_config.connector_profile_credentials.infor_nexus` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsInforNexus?
  >?
  inforNexus,

  /// Connector-specific credentials required when using Marketo. See `connector_profile_config.connector_profile_credentials.marketo` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsMarketo?
  >?
  marketo,

  /// Connector-specific credentials required when using Amazon Redshift. See `connector_profile_config.connector_profile_credentials.redshift` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsRedshift?
  >?
  redshift,

  /// Connector-specific credentials required when using Salesforce. See `connector_profile_config.connector_profile_credentials.salesforce` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSalesforce?
  >?
  salesforce,

  /// Connector-specific credentials required when using SAPOData. See `connector_profile_config.connector_profile_credentials.sapo_data` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSapoData?
  >?
  sapoData,

  /// Connector-specific credentials required when using ServiceNow. See `connector_profile_config.connector_profile_credentials.service_now` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsServiceNow?
  >?
  serviceNow,

  /// Connector-specific credentials required when using Singular. See `connector_profile_config.connector_profile_credentials.singular` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSingular?
  >?
  singular,

  /// Connector-specific credentials required when using Slack. See `connector_profile_config.connector_profile_credentials.slack` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSlack?
  >?
  slack,

  /// Connector-specific credentials required when using Snowflake. See `connector_profile_config.connector_profile_credentials.snowflake` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSnowflake?
  >?
  snowflake,

  /// Connector-specific credentials required when using Trend Micro. See `connector_profile_config.connector_profile_credentials.trendmicro` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsTrendmicro?
  >?
  trendmicro,

  /// Connector-specific credentials required when using Veeva. See `connector_profile_config.connector_profile_credentials.veeva` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsVeeva?
  >?
  veeva,

  /// Connector-specific credentials required when using Zendesk. See `connector_profile_config.connector_profile_credentials.zendesk` Block for details.
  final pulumi.Input<
    ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsZendesk?
  >?
  zendesk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amplitude':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsAmplitude,
            Map<String, dynamic>
          >(amplitude, (value) => value.toMap()),
      'customConnector':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsCustomConnector,
            Map<String, dynamic>
          >(customConnector, (value) => value.toMap()),
      'datadog':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsDatadog,
            Map<String, dynamic>
          >(datadog, (value) => value.toMap()),
      'dynatrace':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsDynatrace,
            Map<String, dynamic>
          >(dynatrace, (value) => value.toMap()),
      'googleAnalytics':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsGoogleAnalytics,
            Map<String, dynamic>
          >(googleAnalytics, (value) => value.toMap()),
      'honeycode':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsHoneycode,
            Map<String, dynamic>
          >(honeycode, (value) => value.toMap()),
      'inforNexus':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsInforNexus,
            Map<String, dynamic>
          >(inforNexus, (value) => value.toMap()),
      'marketo':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsMarketo,
            Map<String, dynamic>
          >(marketo, (value) => value.toMap()),
      'redshift':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsRedshift,
            Map<String, dynamic>
          >(redshift, (value) => value.toMap()),
      'salesforce':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSalesforce,
            Map<String, dynamic>
          >(salesforce, (value) => value.toMap()),
      'sapoData':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSapoData,
            Map<String, dynamic>
          >(sapoData, (value) => value.toMap()),
      'serviceNow':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsServiceNow,
            Map<String, dynamic>
          >(serviceNow, (value) => value.toMap()),
      'singular':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSingular,
            Map<String, dynamic>
          >(singular, (value) => value.toMap()),
      'slack':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSlack,
            Map<String, dynamic>
          >(slack, (value) => value.toMap()),
      'snowflake':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSnowflake,
            Map<String, dynamic>
          >(snowflake, (value) => value.toMap()),
      'trendmicro':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsTrendmicro,
            Map<String, dynamic>
          >(trendmicro, (value) => value.toMap()),
      'veeva':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsVeeva,
            Map<String, dynamic>
          >(veeva, (value) => value.toMap()),
      'zendesk':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsZendesk,
            Map<String, dynamic>
          >(zendesk, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amplitude: pulumi.decodeOptionalObjectInput(
        map['amplitude'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsAmplitude
            .fromMap,
      ),
      customConnector: pulumi.decodeOptionalObjectInput(
        map['customConnector'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsCustomConnector
            .fromMap,
      ),
      datadog: pulumi.decodeOptionalObjectInput(
        map['datadog'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsDatadog
            .fromMap,
      ),
      dynatrace: pulumi.decodeOptionalObjectInput(
        map['dynatrace'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsDynatrace
            .fromMap,
      ),
      googleAnalytics: pulumi.decodeOptionalObjectInput(
        map['googleAnalytics'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsGoogleAnalytics
            .fromMap,
      ),
      honeycode: pulumi.decodeOptionalObjectInput(
        map['honeycode'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsHoneycode
            .fromMap,
      ),
      inforNexus: pulumi.decodeOptionalObjectInput(
        map['inforNexus'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsInforNexus
            .fromMap,
      ),
      marketo: pulumi.decodeOptionalObjectInput(
        map['marketo'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsMarketo
            .fromMap,
      ),
      redshift: pulumi.decodeOptionalObjectInput(
        map['redshift'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsRedshift
            .fromMap,
      ),
      salesforce: pulumi.decodeOptionalObjectInput(
        map['salesforce'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSalesforce
            .fromMap,
      ),
      sapoData: pulumi.decodeOptionalObjectInput(
        map['sapoData'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSapoData
            .fromMap,
      ),
      serviceNow: pulumi.decodeOptionalObjectInput(
        map['serviceNow'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsServiceNow
            .fromMap,
      ),
      singular: pulumi.decodeOptionalObjectInput(
        map['singular'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSingular
            .fromMap,
      ),
      slack: pulumi.decodeOptionalObjectInput(
        map['slack'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSlack
            .fromMap,
      ),
      snowflake: pulumi.decodeOptionalObjectInput(
        map['snowflake'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSnowflake
            .fromMap,
      ),
      trendmicro: pulumi.decodeOptionalObjectInput(
        map['trendmicro'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsTrendmicro
            .fromMap,
      ),
      veeva: pulumi.decodeOptionalObjectInput(
        map['veeva'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsVeeva
            .fromMap,
      ),
      zendesk: pulumi.decodeOptionalObjectInput(
        map['zendesk'],
        ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsZendesk
            .fromMap,
      ),
    );
  }
}
