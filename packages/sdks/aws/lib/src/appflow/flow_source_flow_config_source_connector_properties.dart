// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_source_flow_config_source_connector_properties_amplitude.dart';
import 'flow_source_flow_config_source_connector_properties_custom_connector.dart';
import 'flow_source_flow_config_source_connector_properties_datadog.dart';
import 'flow_source_flow_config_source_connector_properties_dynatrace.dart';
import 'flow_source_flow_config_source_connector_properties_google_analytics.dart';
import 'flow_source_flow_config_source_connector_properties_infor_nexus.dart';
import 'flow_source_flow_config_source_connector_properties_marketo.dart';
import 'flow_source_flow_config_source_connector_properties_s3.dart';
import 'flow_source_flow_config_source_connector_properties_salesforce.dart';
import 'flow_source_flow_config_source_connector_properties_sapo_data.dart';
import 'flow_source_flow_config_source_connector_properties_service_now.dart';
import 'flow_source_flow_config_source_connector_properties_singular.dart';
import 'flow_source_flow_config_source_connector_properties_slack.dart';
import 'flow_source_flow_config_source_connector_properties_trendmicro.dart';
import 'flow_source_flow_config_source_connector_properties_veeva.dart';
import 'flow_source_flow_config_source_connector_properties_zendesk.dart';

class const FlowSourceFlowConfigSourceConnectorProperties({
  final pulumi.Input<FlowSourceFlowConfigSourceConnectorPropertiesAmplitude?>?
  amplitude,
  final pulumi.Input<
    FlowSourceFlowConfigSourceConnectorPropertiesCustomConnector?
  >?
  customConnector,
  final pulumi.Input<FlowSourceFlowConfigSourceConnectorPropertiesDatadog?>?
  datadog,
  final pulumi.Input<FlowSourceFlowConfigSourceConnectorPropertiesDynatrace?>?
  dynatrace,
  final pulumi.Input<
    FlowSourceFlowConfigSourceConnectorPropertiesGoogleAnalytics?
  >?
  googleAnalytics,
  final pulumi.Input<FlowSourceFlowConfigSourceConnectorPropertiesInforNexus?>?
  inforNexus,
  final pulumi.Input<FlowSourceFlowConfigSourceConnectorPropertiesMarketo?>?
  marketo,
  final pulumi.Input<FlowSourceFlowConfigSourceConnectorPropertiesS3?>? s3,
  final pulumi.Input<FlowSourceFlowConfigSourceConnectorPropertiesSalesforce?>?
  salesforce,
  final pulumi.Input<FlowSourceFlowConfigSourceConnectorPropertiesSapoData?>?
  sapoData,
  final pulumi.Input<FlowSourceFlowConfigSourceConnectorPropertiesServiceNow?>?
  serviceNow,
  final pulumi.Input<FlowSourceFlowConfigSourceConnectorPropertiesSingular?>?
  singular,
  final pulumi.Input<FlowSourceFlowConfigSourceConnectorPropertiesSlack?>?
  slack,
  final pulumi.Input<FlowSourceFlowConfigSourceConnectorPropertiesTrendmicro?>?
  trendmicro,
  final pulumi.Input<FlowSourceFlowConfigSourceConnectorPropertiesVeeva?>?
  veeva,
  final pulumi.Input<FlowSourceFlowConfigSourceConnectorPropertiesZendesk?>?
  zendesk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amplitude':
          ?pulumi.Input.mapOptionalInputValue<
            FlowSourceFlowConfigSourceConnectorPropertiesAmplitude,
            Map<String, dynamic>
          >(amplitude, (value) => value.toMap()),
      'customConnector':
          ?pulumi.Input.mapOptionalInputValue<
            FlowSourceFlowConfigSourceConnectorPropertiesCustomConnector,
            Map<String, dynamic>
          >(customConnector, (value) => value.toMap()),
      'datadog':
          ?pulumi.Input.mapOptionalInputValue<
            FlowSourceFlowConfigSourceConnectorPropertiesDatadog,
            Map<String, dynamic>
          >(datadog, (value) => value.toMap()),
      'dynatrace':
          ?pulumi.Input.mapOptionalInputValue<
            FlowSourceFlowConfigSourceConnectorPropertiesDynatrace,
            Map<String, dynamic>
          >(dynatrace, (value) => value.toMap()),
      'googleAnalytics':
          ?pulumi.Input.mapOptionalInputValue<
            FlowSourceFlowConfigSourceConnectorPropertiesGoogleAnalytics,
            Map<String, dynamic>
          >(googleAnalytics, (value) => value.toMap()),
      'inforNexus':
          ?pulumi.Input.mapOptionalInputValue<
            FlowSourceFlowConfigSourceConnectorPropertiesInforNexus,
            Map<String, dynamic>
          >(inforNexus, (value) => value.toMap()),
      'marketo':
          ?pulumi.Input.mapOptionalInputValue<
            FlowSourceFlowConfigSourceConnectorPropertiesMarketo,
            Map<String, dynamic>
          >(marketo, (value) => value.toMap()),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            FlowSourceFlowConfigSourceConnectorPropertiesS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
      'salesforce':
          ?pulumi.Input.mapOptionalInputValue<
            FlowSourceFlowConfigSourceConnectorPropertiesSalesforce,
            Map<String, dynamic>
          >(salesforce, (value) => value.toMap()),
      'sapoData':
          ?pulumi.Input.mapOptionalInputValue<
            FlowSourceFlowConfigSourceConnectorPropertiesSapoData,
            Map<String, dynamic>
          >(sapoData, (value) => value.toMap()),
      'serviceNow':
          ?pulumi.Input.mapOptionalInputValue<
            FlowSourceFlowConfigSourceConnectorPropertiesServiceNow,
            Map<String, dynamic>
          >(serviceNow, (value) => value.toMap()),
      'singular':
          ?pulumi.Input.mapOptionalInputValue<
            FlowSourceFlowConfigSourceConnectorPropertiesSingular,
            Map<String, dynamic>
          >(singular, (value) => value.toMap()),
      'slack':
          ?pulumi.Input.mapOptionalInputValue<
            FlowSourceFlowConfigSourceConnectorPropertiesSlack,
            Map<String, dynamic>
          >(slack, (value) => value.toMap()),
      'trendmicro':
          ?pulumi.Input.mapOptionalInputValue<
            FlowSourceFlowConfigSourceConnectorPropertiesTrendmicro,
            Map<String, dynamic>
          >(trendmicro, (value) => value.toMap()),
      'veeva':
          ?pulumi.Input.mapOptionalInputValue<
            FlowSourceFlowConfigSourceConnectorPropertiesVeeva,
            Map<String, dynamic>
          >(veeva, (value) => value.toMap()),
      'zendesk':
          ?pulumi.Input.mapOptionalInputValue<
            FlowSourceFlowConfigSourceConnectorPropertiesZendesk,
            Map<String, dynamic>
          >(zendesk, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amplitude: pulumi.decodeOptionalObjectInput(
        map['amplitude'],
        FlowSourceFlowConfigSourceConnectorPropertiesAmplitude.fromMap,
      ),
      customConnector: pulumi.decodeOptionalObjectInput(
        map['customConnector'],
        FlowSourceFlowConfigSourceConnectorPropertiesCustomConnector.fromMap,
      ),
      datadog: pulumi.decodeOptionalObjectInput(
        map['datadog'],
        FlowSourceFlowConfigSourceConnectorPropertiesDatadog.fromMap,
      ),
      dynatrace: pulumi.decodeOptionalObjectInput(
        map['dynatrace'],
        FlowSourceFlowConfigSourceConnectorPropertiesDynatrace.fromMap,
      ),
      googleAnalytics: pulumi.decodeOptionalObjectInput(
        map['googleAnalytics'],
        FlowSourceFlowConfigSourceConnectorPropertiesGoogleAnalytics.fromMap,
      ),
      inforNexus: pulumi.decodeOptionalObjectInput(
        map['inforNexus'],
        FlowSourceFlowConfigSourceConnectorPropertiesInforNexus.fromMap,
      ),
      marketo: pulumi.decodeOptionalObjectInput(
        map['marketo'],
        FlowSourceFlowConfigSourceConnectorPropertiesMarketo.fromMap,
      ),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        FlowSourceFlowConfigSourceConnectorPropertiesS3.fromMap,
      ),
      salesforce: pulumi.decodeOptionalObjectInput(
        map['salesforce'],
        FlowSourceFlowConfigSourceConnectorPropertiesSalesforce.fromMap,
      ),
      sapoData: pulumi.decodeOptionalObjectInput(
        map['sapoData'],
        FlowSourceFlowConfigSourceConnectorPropertiesSapoData.fromMap,
      ),
      serviceNow: pulumi.decodeOptionalObjectInput(
        map['serviceNow'],
        FlowSourceFlowConfigSourceConnectorPropertiesServiceNow.fromMap,
      ),
      singular: pulumi.decodeOptionalObjectInput(
        map['singular'],
        FlowSourceFlowConfigSourceConnectorPropertiesSingular.fromMap,
      ),
      slack: pulumi.decodeOptionalObjectInput(
        map['slack'],
        FlowSourceFlowConfigSourceConnectorPropertiesSlack.fromMap,
      ),
      trendmicro: pulumi.decodeOptionalObjectInput(
        map['trendmicro'],
        FlowSourceFlowConfigSourceConnectorPropertiesTrendmicro.fromMap,
      ),
      veeva: pulumi.decodeOptionalObjectInput(
        map['veeva'],
        FlowSourceFlowConfigSourceConnectorPropertiesVeeva.fromMap,
      ),
      zendesk: pulumi.decodeOptionalObjectInput(
        map['zendesk'],
        FlowSourceFlowConfigSourceConnectorPropertiesZendesk.fromMap,
      ),
    );
  }
}
