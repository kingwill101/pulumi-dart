// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_flex_consumption_site_config_app_service_logs.dart';
import 'app_flex_consumption_site_config_cors.dart';
import 'app_flex_consumption_site_config_ip_restriction.dart';
import 'app_flex_consumption_site_config_scm_ip_restriction.dart';

class const AppFlexConsumptionSiteConfig({
  /// The URL of the API definition that describes this Linux Function App.
  final pulumi.Input<String?>? apiDefinitionUrl,

  /// The ID of the API Management API for this Linux Function App.
  final pulumi.Input<String?>? apiManagementApiId,

  /// The App command line to launch.
  final pulumi.Input<String?>? appCommandLine,

  /// An `appServiceLogs` block as defined above.
  final pulumi.Input<AppFlexConsumptionSiteConfigAppServiceLogs?>?
  appServiceLogs,

  /// The Connection String for linking the Linux Function App to Application Insights.
  final pulumi.Input<String?>? applicationInsightsConnectionString,

  /// The Instrumentation Key for connecting the Linux Function App to Application Insights.
  final pulumi.Input<String?>? applicationInsightsKey,

  /// The Client ID of the Managed Service Identity to use for connections to the Azure Container Registry.
  final pulumi.Input<String?>? containerRegistryManagedIdentityClientId,

  /// Should connections for Azure Container Registry use Managed Identity.
  final pulumi.Input<bool?>? containerRegistryUseManagedIdentity,

  /// A `cors` block as defined above.
  final pulumi.Input<AppFlexConsumptionSiteConfigCors?>? cors,

  /// Specifies a list of Default Documents for the Linux Web App.
  final pulumi.Input<List<String>?>? defaultDocuments,

  /// Is detailed error logging enabled
  final pulumi.Input<bool?>? detailedErrorLoggingEnabled,

  /// The number of minimum instances for this Linux Function App. Only affects apps on Elastic Premium plans.
  final pulumi.Input<int?>? elasticInstanceMinimum,

  /// The amount of time in minutes that a node can be unhealthy before being removed from the load balancer. Possible values are between `2` and `10`. Only valid in conjunction with `healthCheckPath`.
  final pulumi.Input<int?>? healthCheckEvictionTimeInMin,

  /// The path to be checked for this function app health.
  final pulumi.Input<String?>? healthCheckPath,

  /// Specifies if the HTTP2 protocol should be enabled. Defaults to `false`.
  final pulumi.Input<bool?>? http2Enabled,

  /// The Default action for traffic that does not match any `ipRestriction` rule. possible values include `Allow` and `Deny`. Defaults to `Allow`.
  final pulumi.Input<String?>? ipRestrictionDefaultAction,

  /// One or more `ipRestriction` blocks as defined above.
  final pulumi.Input<List<AppFlexConsumptionSiteConfigIpRestriction>?>?
  ipRestrictions,

  /// The Site load balancing mode. Possible values include: `WeightedRoundRobin`, `LeastRequests`, `LeastResponseTime`, `WeightedTotalTraffic`, `RequestHash`, `PerSiteRoundRobin`. Defaults to `LeastRequests` if omitted.
  final pulumi.Input<String?>? loadBalancingMode,

  /// Managed pipeline mode. Possible values include: `Integrated`, `Classic`. Defaults to `Integrated`.
  final pulumi.Input<String?>? managedPipelineMode,

  /// The configures the minimum version of TLS required for SSL requests. Possible values include: `1.0`, `1.1`, `1.2` and `1.3`. Defaults to `1.2`.
  final pulumi.Input<String?>? minimumTlsVersion,

  /// Should Remote Debugging be enabled. Defaults to `false`.
  final pulumi.Input<bool?>? remoteDebuggingEnabled,

  /// The Remote Debugging Version. Possible values include `VS2017`, `VS2019`, and `VS2022`.
  final pulumi.Input<String?>? remoteDebuggingVersion,

  /// Should Scale Monitoring of the Functions Runtime be enabled?
  ///
  /// &gt; **Note:** Functions runtime scale monitoring can only be enabled for Elastic Premium Function Apps or Workflow Standard Logic Apps and requires a minimum prewarmed instance count of 1.
  final pulumi.Input<bool?>? runtimeScaleMonitoringEnabled,

  /// The Default action for traffic that does not match any `scmIpRestriction` rule. possible values include `Allow` and `Deny`. Defaults to `Allow`.
  final pulumi.Input<String?>? scmIpRestrictionDefaultAction,

  /// One or more `scmIpRestriction` blocks as defined above.
  final pulumi.Input<List<AppFlexConsumptionSiteConfigScmIpRestriction>?>?
  scmIpRestrictions,

  /// The minimum version of TLS required for SSL requests to the SCM site. Possible values include `1.0`, `1.1`, `1.2` and `1.3`. Defaults to `1.2`.
  final pulumi.Input<String?>? scmMinimumTlsVersion,

  /// The SCM Type in use by the Linux Function App.
  final pulumi.Input<String?>? scmType,

  /// Should the Linux Function App `ipRestriction` configuration be used for the SCM also.
  final pulumi.Input<bool?>? scmUseMainIpRestriction,

  /// Should the Linux Web App Linux Function App use a 32-bit worker. Defaults to `false`.
  final pulumi.Input<bool?>? use32BitWorker,

  /// Should the Linux Function App route all traffic through the virtual network. Defaults to `false`.
  final pulumi.Input<bool?>? vnetRouteAllEnabled,

  /// Should Web Sockets be enabled. Defaults to `false`.
  final pulumi.Input<bool?>? websocketsEnabled,

  /// The number of Workers for this Linux Function App.
  final pulumi.Input<int?>? workerCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiDefinitionUrl': ?apiDefinitionUrl,
      'apiManagementApiId': ?apiManagementApiId,
      'appCommandLine': ?appCommandLine,
      'appServiceLogs':
          ?pulumi.Input.mapOptionalInputValue<
            AppFlexConsumptionSiteConfigAppServiceLogs,
            Map<String, dynamic>
          >(appServiceLogs, (value) => value.toMap()),
      'applicationInsightsConnectionString':
          ?applicationInsightsConnectionString,
      'applicationInsightsKey': ?applicationInsightsKey,
      'containerRegistryManagedIdentityClientId':
          ?containerRegistryManagedIdentityClientId,
      'containerRegistryUseManagedIdentity':
          ?containerRegistryUseManagedIdentity,
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            AppFlexConsumptionSiteConfigCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'defaultDocuments': ?defaultDocuments,
      'detailedErrorLoggingEnabled': ?detailedErrorLoggingEnabled,
      'elasticInstanceMinimum': ?elasticInstanceMinimum,
      'healthCheckEvictionTimeInMin': ?healthCheckEvictionTimeInMin,
      'healthCheckPath': ?healthCheckPath,
      'http2Enabled': ?http2Enabled,
      'ipRestrictionDefaultAction': ?ipRestrictionDefaultAction,
      'ipRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppFlexConsumptionSiteConfigIpRestriction>,
            List<Map<String, dynamic>>
          >(
            ipRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  AppFlexConsumptionSiteConfigIpRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancingMode': ?loadBalancingMode,
      'managedPipelineMode': ?managedPipelineMode,
      'minimumTlsVersion': ?minimumTlsVersion,
      'remoteDebuggingEnabled': ?remoteDebuggingEnabled,
      'remoteDebuggingVersion': ?remoteDebuggingVersion,
      'runtimeScaleMonitoringEnabled': ?runtimeScaleMonitoringEnabled,
      'scmIpRestrictionDefaultAction': ?scmIpRestrictionDefaultAction,
      'scmIpRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppFlexConsumptionSiteConfigScmIpRestriction>,
            List<Map<String, dynamic>>
          >(
            scmIpRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  AppFlexConsumptionSiteConfigScmIpRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scmMinimumTlsVersion': ?scmMinimumTlsVersion,
      'scmType': ?scmType,
      'scmUseMainIpRestriction': ?scmUseMainIpRestriction,
      'use32BitWorker': ?use32BitWorker,
      'vnetRouteAllEnabled': ?vnetRouteAllEnabled,
      'websocketsEnabled': ?websocketsEnabled,
      'workerCount': ?workerCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiDefinitionUrl: pulumi.decodeOptionalInput(
        map['apiDefinitionUrl'],
        pulumi.decodeString,
      ),
      apiManagementApiId: pulumi.decodeOptionalInput(
        map['apiManagementApiId'],
        pulumi.decodeString,
      ),
      appCommandLine: pulumi.decodeOptionalInput(
        map['appCommandLine'],
        pulumi.decodeString,
      ),
      appServiceLogs: pulumi.decodeOptionalObjectInput(
        map['appServiceLogs'],
        AppFlexConsumptionSiteConfigAppServiceLogs.fromMap,
      ),
      applicationInsightsConnectionString: pulumi.decodeOptionalInput(
        map['applicationInsightsConnectionString'],
        pulumi.decodeString,
      ),
      applicationInsightsKey: pulumi.decodeOptionalInput(
        map['applicationInsightsKey'],
        pulumi.decodeString,
      ),
      containerRegistryManagedIdentityClientId: pulumi.decodeOptionalInput(
        map['containerRegistryManagedIdentityClientId'],
        pulumi.decodeString,
      ),
      containerRegistryUseManagedIdentity: pulumi.decodeOptionalInput(
        map['containerRegistryUseManagedIdentity'],
        pulumi.decodeBool,
      ),
      cors: pulumi.decodeOptionalObjectInput(
        map['cors'],
        AppFlexConsumptionSiteConfigCors.fromMap,
      ),
      defaultDocuments: pulumi.decodeOptionalInput(
        map['defaultDocuments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      detailedErrorLoggingEnabled: pulumi.decodeOptionalInput(
        map['detailedErrorLoggingEnabled'],
        pulumi.decodeBool,
      ),
      elasticInstanceMinimum: pulumi.decodeOptionalInput(
        map['elasticInstanceMinimum'],
        pulumi.decodeInt,
      ),
      healthCheckEvictionTimeInMin: pulumi.decodeOptionalInput(
        map['healthCheckEvictionTimeInMin'],
        pulumi.decodeInt,
      ),
      healthCheckPath: pulumi.decodeOptionalInput(
        map['healthCheckPath'],
        pulumi.decodeString,
      ),
      http2Enabled: pulumi.decodeOptionalInput(
        map['http2Enabled'],
        pulumi.decodeBool,
      ),
      ipRestrictionDefaultAction: pulumi.decodeOptionalInput(
        map['ipRestrictionDefaultAction'],
        pulumi.decodeString,
      ),
      ipRestrictions: pulumi.decodeOptionalInput(
        map['ipRestrictions'],
        (value) => pulumi.decodeObjectList(
          value,
          AppFlexConsumptionSiteConfigIpRestriction.fromMap,
        ),
      ),
      loadBalancingMode: pulumi.decodeOptionalInput(
        map['loadBalancingMode'],
        pulumi.decodeString,
      ),
      managedPipelineMode: pulumi.decodeOptionalInput(
        map['managedPipelineMode'],
        pulumi.decodeString,
      ),
      minimumTlsVersion: pulumi.decodeOptionalInput(
        map['minimumTlsVersion'],
        pulumi.decodeString,
      ),
      remoteDebuggingEnabled: pulumi.decodeOptionalInput(
        map['remoteDebuggingEnabled'],
        pulumi.decodeBool,
      ),
      remoteDebuggingVersion: pulumi.decodeOptionalInput(
        map['remoteDebuggingVersion'],
        pulumi.decodeString,
      ),
      runtimeScaleMonitoringEnabled: pulumi.decodeOptionalInput(
        map['runtimeScaleMonitoringEnabled'],
        pulumi.decodeBool,
      ),
      scmIpRestrictionDefaultAction: pulumi.decodeOptionalInput(
        map['scmIpRestrictionDefaultAction'],
        pulumi.decodeString,
      ),
      scmIpRestrictions: pulumi.decodeOptionalInput(
        map['scmIpRestrictions'],
        (value) => pulumi.decodeObjectList(
          value,
          AppFlexConsumptionSiteConfigScmIpRestriction.fromMap,
        ),
      ),
      scmMinimumTlsVersion: pulumi.decodeOptionalInput(
        map['scmMinimumTlsVersion'],
        pulumi.decodeString,
      ),
      scmType: pulumi.decodeOptionalInput(map['scmType'], pulumi.decodeString),
      scmUseMainIpRestriction: pulumi.decodeOptionalInput(
        map['scmUseMainIpRestriction'],
        pulumi.decodeBool,
      ),
      use32BitWorker: pulumi.decodeOptionalInput(
        map['use32BitWorker'],
        pulumi.decodeBool,
      ),
      vnetRouteAllEnabled: pulumi.decodeOptionalInput(
        map['vnetRouteAllEnabled'],
        pulumi.decodeBool,
      ),
      websocketsEnabled: pulumi.decodeOptionalInput(
        map['websocketsEnabled'],
        pulumi.decodeBool,
      ),
      workerCount: pulumi.decodeOptionalInput(
        map['workerCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
