// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_advanced_api_ops_config.dart';
import 'google_cloud_apigee_v1_analytics_config.dart';
import 'google_cloud_apigee_v1_api_security_config.dart';
import 'google_cloud_apigee_v1_connectors_platform_config.dart';
import 'google_cloud_apigee_v1_integration_config.dart';
import 'google_cloud_apigee_v1_monetization_config.dart';

/// Add-on configurations for the Apigee organization.
class const GoogleCloudApigeeV1AddonsConfig({
  /// Configuration for the Advanced API Ops add-on.
  final pulumi.Input<GoogleCloudApigeeV1AdvancedApiOpsConfig?>?
  advancedApiOpsConfig,

  /// Configuration for the Analytics add-on.
  final pulumi.Input<GoogleCloudApigeeV1AnalyticsConfig?>? analyticsConfig,

  /// Configuration for the API Security add-on.
  final pulumi.Input<GoogleCloudApigeeV1ApiSecurityConfig?>? apiSecurityConfig,

  /// Configuration for the Connectors Platform add-on.
  final pulumi.Input<GoogleCloudApigeeV1ConnectorsPlatformConfig?>?
  connectorsPlatformConfig,

  /// Configuration for the Integration add-on.
  final pulumi.Input<GoogleCloudApigeeV1IntegrationConfig?>? integrationConfig,

  /// Configuration for the Monetization add-on.
  final pulumi.Input<GoogleCloudApigeeV1MonetizationConfig?>?
  monetizationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedApiOpsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudApigeeV1AdvancedApiOpsConfig,
            Map<String, dynamic>
          >(advancedApiOpsConfig, (value) => value.toMap()),
      'analyticsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudApigeeV1AnalyticsConfig,
            Map<String, dynamic>
          >(analyticsConfig, (value) => value.toMap()),
      'apiSecurityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudApigeeV1ApiSecurityConfig,
            Map<String, dynamic>
          >(apiSecurityConfig, (value) => value.toMap()),
      'connectorsPlatformConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudApigeeV1ConnectorsPlatformConfig,
            Map<String, dynamic>
          >(connectorsPlatformConfig, (value) => value.toMap()),
      'integrationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudApigeeV1IntegrationConfig,
            Map<String, dynamic>
          >(integrationConfig, (value) => value.toMap()),
      'monetizationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudApigeeV1MonetizationConfig,
            Map<String, dynamic>
          >(monetizationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedApiOpsConfig: pulumi.decodeOptionalObjectInput(
        map['advancedApiOpsConfig'],
        GoogleCloudApigeeV1AdvancedApiOpsConfig.fromMap,
      ),
      analyticsConfig: pulumi.decodeOptionalObjectInput(
        map['analyticsConfig'],
        GoogleCloudApigeeV1AnalyticsConfig.fromMap,
      ),
      apiSecurityConfig: pulumi.decodeOptionalObjectInput(
        map['apiSecurityConfig'],
        GoogleCloudApigeeV1ApiSecurityConfig.fromMap,
      ),
      connectorsPlatformConfig: pulumi.decodeOptionalObjectInput(
        map['connectorsPlatformConfig'],
        GoogleCloudApigeeV1ConnectorsPlatformConfig.fromMap,
      ),
      integrationConfig: pulumi.decodeOptionalObjectInput(
        map['integrationConfig'],
        GoogleCloudApigeeV1IntegrationConfig.fromMap,
      ),
      monetizationConfig: pulumi.decodeOptionalObjectInput(
        map['monetizationConfig'],
        GoogleCloudApigeeV1MonetizationConfig.fromMap,
      ),
    );
  }
}
