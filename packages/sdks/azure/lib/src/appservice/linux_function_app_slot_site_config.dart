// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_function_app_slot_site_config_app_service_logs.dart';
import 'linux_function_app_slot_site_config_application_stack.dart';
import 'linux_function_app_slot_site_config_cors.dart';
import 'linux_function_app_slot_site_config_ip_restriction.dart';
import 'linux_function_app_slot_site_config_scm_ip_restriction.dart';

class const LinuxFunctionAppSlotSiteConfig({
  /// If this Linux Web App is Always On enabled. Defaults to `false`.
  final pulumi.Input<bool?>? alwaysOn,

  /// The URL of the API definition that describes this Linux Function App.
  final pulumi.Input<String?>? apiDefinitionUrl,

  /// The ID of the API Management API for this Linux Function App.
  final pulumi.Input<String?>? apiManagementApiId,

  /// The program and any arguments used to launch this app via the command line. (Example `node myapp.js`).
  final pulumi.Input<String?>? appCommandLine,

  /// The number of workers this function app can scale out to. Only applicable to apps on the Consumption and Premium plan.
  final pulumi.Input<int?>? appScaleLimit,

  /// an `appServiceLogs` block as detailed below.
  final pulumi.Input<LinuxFunctionAppSlotSiteConfigAppServiceLogs?>?
  appServiceLogs,

  /// The Connection String for linking the Linux Function App to Application Insights.
  final pulumi.Input<String?>? applicationInsightsConnectionString,

  /// The Instrumentation Key for connecting the Linux Function App to Application Insights.
  final pulumi.Input<String?>? applicationInsightsKey,

  /// an `applicationStack` block as detailed below.
  final pulumi.Input<LinuxFunctionAppSlotSiteConfigApplicationStack?>?
  applicationStack,

  /// The name of the slot to automatically swap with when this slot is successfully deployed.
  final pulumi.Input<String?>? autoSwapSlotName,

  /// The Client ID of the Managed Service Identity to use for connections to the Azure Container Registry.
  final pulumi.Input<String?>? containerRegistryManagedIdentityClientId,

  /// Should connections for Azure Container Registry use Managed Identity.
  final pulumi.Input<bool?>? containerRegistryUseManagedIdentity,

  /// a `cors` block as detailed below.
  final pulumi.Input<LinuxFunctionAppSlotSiteConfigCors?>? cors,

  /// Specifies a list of Default Documents for the Linux Web App.
  final pulumi.Input<List<String>?>? defaultDocuments,

  /// Is detailed error logging enabled
  final pulumi.Input<bool?>? detailedErrorLoggingEnabled,

  /// The number of minimum instances for this Linux Function App. Only affects apps on Elastic Premium plans.
  final pulumi.Input<int?>? elasticInstanceMinimum,

  /// State of FTP / FTPS service for this function app. Possible values include: `AllAllowed`, `FtpsOnly` and `Disabled`. Defaults to `Disabled`.
  final pulumi.Input<String?>? ftpsState,

  /// The amount of time in minutes that a node is unhealthy before being removed from the load balancer. Possible values are between `2` and `10`. Defaults to `0`. Only valid in conjunction with `healthCheckPath`.
  final pulumi.Input<int?>? healthCheckEvictionTimeInMin,

  /// The path to be checked for this function app health.
  final pulumi.Input<String?>? healthCheckPath,

  /// Specifies if the HTTP2 protocol should be enabled. Defaults to `false`.
  final pulumi.Input<bool?>? http2Enabled,

  /// The Default action for traffic that does not match any `ipRestriction` rule. possible values include `Allow` and `Deny`. Defaults to `Allow`.
  final pulumi.Input<String?>? ipRestrictionDefaultAction,

  /// an `ipRestriction` block as detailed below.
  final pulumi.Input<List<LinuxFunctionAppSlotSiteConfigIpRestriction>?>?
  ipRestrictions,

  /// The Linux FX Version
  final pulumi.Input<String?>? linuxFxVersion,

  /// The Site load balancing mode. Possible values include: `WeightedRoundRobin`, `LeastRequests`, `LeastResponseTime`, `WeightedTotalTraffic`, `RequestHash`, `PerSiteRoundRobin`. Defaults to `LeastRequests` if omitted.
  final pulumi.Input<String?>? loadBalancingMode,

  /// The Managed Pipeline mode. Possible values include: `Integrated`, `Classic`. Defaults to `Integrated`.
  final pulumi.Input<String?>? managedPipelineMode,

  /// The configures the minimum cipher suite of TLS required for SSL requests. Possible values include: `TLS_AES_128_GCM_SHA256`,`TLS_AES_256_GCM_SHA384"`,`TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA256"`,`TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256"`,`TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384"`,`TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA"`,`TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256"`,`TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256"`,`TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA"`,`TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384"`,`TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384"`, `TLS_RSA_WITH_AES_128_CBC_SHA"`,`TLS_RSA_WITH_AES_128_CBC_SHA256"`,`TLS_RSA_WITH_AES_128_GCM_SHA256"`,`TLS_RSA_WITH_AES_256_CBC_SHA"`,`TLS_RSA_WITH_AES_256_CBC_SHA256"`,`TLS_RSA_WITH_AES_256_GCM_SHA384"`.
  final pulumi.Input<String?>? minimumTlsCipherSuite,

  /// The configures the minimum version of TLS required for SSL requests. Possible values include: `1.0`, `1.1`, `1.2` and `1.3`. Defaults to `1.2`.
  final pulumi.Input<String?>? minimumTlsVersion,

  /// The number of pre-warmed instances for this function app. Only affects apps on an Elastic Premium plan.
  final pulumi.Input<int?>? preWarmedInstanceCount,

  /// Should Remote Debugging be enabled. Defaults to `false`.
  final pulumi.Input<bool?>? remoteDebuggingEnabled,

  /// The Remote Debugging Version. Currently only `VS2022` is supported.
  final pulumi.Input<String?>? remoteDebuggingVersion,

  /// Should Functions Runtime Scale Monitoring be enabled.
  ///
  /// &gt; **Note:** Functions runtime scale monitoring can only be enabled for Elastic Premium Function Apps or Workflow Standard Logic Apps and requires a minimum prewarmed instance count of 1.
  final pulumi.Input<bool?>? runtimeScaleMonitoringEnabled,

  /// The Default action for traffic that does not match any `scmIpRestriction` rule. possible values include `Allow` and `Deny`. Defaults to `Allow`.
  final pulumi.Input<String?>? scmIpRestrictionDefaultAction,

  /// a `scmIpRestriction` block as detailed below.
  final pulumi.Input<List<LinuxFunctionAppSlotSiteConfigScmIpRestriction>?>?
  scmIpRestrictions,

  /// Configures the minimum version of TLS required for SSL requests to the SCM site Possible values include: `1.0`, `1.1`, `1.2` and `1.3`. Defaults to `1.2`.
  final pulumi.Input<String?>? scmMinimumTlsVersion,

  /// The SCM Type in use by the Linux Function App.
  final pulumi.Input<String?>? scmType,

  /// Should the Linux Function App `ipRestriction` configuration be used for the SCM also.
  final pulumi.Input<bool?>? scmUseMainIpRestriction,

  /// Should the Linux Web App use a 32-bit worker.
  final pulumi.Input<bool?>? use32BitWorker,

  /// Should all outbound traffic to have NAT Gateways, Network Security Groups and User Defined Routes applied? Defaults to `false`.
  final pulumi.Input<bool?>? vnetRouteAllEnabled,

  /// Should Web Sockets be enabled. Defaults to `false`.
  final pulumi.Input<bool?>? websocketsEnabled,

  /// The number of Workers for this Linux Function App.
  final pulumi.Input<int?>? workerCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysOn': ?alwaysOn,
      'apiDefinitionUrl': ?apiDefinitionUrl,
      'apiManagementApiId': ?apiManagementApiId,
      'appCommandLine': ?appCommandLine,
      'appScaleLimit': ?appScaleLimit,
      'appServiceLogs':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxFunctionAppSlotSiteConfigAppServiceLogs,
            Map<String, dynamic>
          >(appServiceLogs, (value) => value.toMap()),
      'applicationInsightsConnectionString':
          ?applicationInsightsConnectionString,
      'applicationInsightsKey': ?applicationInsightsKey,
      'applicationStack':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxFunctionAppSlotSiteConfigApplicationStack,
            Map<String, dynamic>
          >(applicationStack, (value) => value.toMap()),
      'autoSwapSlotName': ?autoSwapSlotName,
      'containerRegistryManagedIdentityClientId':
          ?containerRegistryManagedIdentityClientId,
      'containerRegistryUseManagedIdentity':
          ?containerRegistryUseManagedIdentity,
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxFunctionAppSlotSiteConfigCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'defaultDocuments': ?defaultDocuments,
      'detailedErrorLoggingEnabled': ?detailedErrorLoggingEnabled,
      'elasticInstanceMinimum': ?elasticInstanceMinimum,
      'ftpsState': ?ftpsState,
      'healthCheckEvictionTimeInMin': ?healthCheckEvictionTimeInMin,
      'healthCheckPath': ?healthCheckPath,
      'http2Enabled': ?http2Enabled,
      'ipRestrictionDefaultAction': ?ipRestrictionDefaultAction,
      'ipRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxFunctionAppSlotSiteConfigIpRestriction>,
            List<Map<String, dynamic>>
          >(
            ipRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxFunctionAppSlotSiteConfigIpRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'linuxFxVersion': ?linuxFxVersion,
      'loadBalancingMode': ?loadBalancingMode,
      'managedPipelineMode': ?managedPipelineMode,
      'minimumTlsCipherSuite': ?minimumTlsCipherSuite,
      'minimumTlsVersion': ?minimumTlsVersion,
      'preWarmedInstanceCount': ?preWarmedInstanceCount,
      'remoteDebuggingEnabled': ?remoteDebuggingEnabled,
      'remoteDebuggingVersion': ?remoteDebuggingVersion,
      'runtimeScaleMonitoringEnabled': ?runtimeScaleMonitoringEnabled,
      'scmIpRestrictionDefaultAction': ?scmIpRestrictionDefaultAction,
      'scmIpRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxFunctionAppSlotSiteConfigScmIpRestriction>,
            List<Map<String, dynamic>>
          >(
            scmIpRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxFunctionAppSlotSiteConfigScmIpRestriction,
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
      alwaysOn: pulumi.decodeOptionalInput(map['alwaysOn'], pulumi.decodeBool),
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
      appScaleLimit: pulumi.decodeOptionalInput(
        map['appScaleLimit'],
        pulumi.decodeInt,
      ),
      appServiceLogs: pulumi.decodeOptionalObjectInput(
        map['appServiceLogs'],
        LinuxFunctionAppSlotSiteConfigAppServiceLogs.fromMap,
      ),
      applicationInsightsConnectionString: pulumi.decodeOptionalInput(
        map['applicationInsightsConnectionString'],
        pulumi.decodeString,
      ),
      applicationInsightsKey: pulumi.decodeOptionalInput(
        map['applicationInsightsKey'],
        pulumi.decodeString,
      ),
      applicationStack: pulumi.decodeOptionalObjectInput(
        map['applicationStack'],
        LinuxFunctionAppSlotSiteConfigApplicationStack.fromMap,
      ),
      autoSwapSlotName: pulumi.decodeOptionalInput(
        map['autoSwapSlotName'],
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
        LinuxFunctionAppSlotSiteConfigCors.fromMap,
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
      ftpsState: pulumi.decodeOptionalInput(
        map['ftpsState'],
        pulumi.decodeString,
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
          LinuxFunctionAppSlotSiteConfigIpRestriction.fromMap,
        ),
      ),
      linuxFxVersion: pulumi.decodeOptionalInput(
        map['linuxFxVersion'],
        pulumi.decodeString,
      ),
      loadBalancingMode: pulumi.decodeOptionalInput(
        map['loadBalancingMode'],
        pulumi.decodeString,
      ),
      managedPipelineMode: pulumi.decodeOptionalInput(
        map['managedPipelineMode'],
        pulumi.decodeString,
      ),
      minimumTlsCipherSuite: pulumi.decodeOptionalInput(
        map['minimumTlsCipherSuite'],
        pulumi.decodeString,
      ),
      minimumTlsVersion: pulumi.decodeOptionalInput(
        map['minimumTlsVersion'],
        pulumi.decodeString,
      ),
      preWarmedInstanceCount: pulumi.decodeOptionalInput(
        map['preWarmedInstanceCount'],
        pulumi.decodeInt,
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
          LinuxFunctionAppSlotSiteConfigScmIpRestriction.fromMap,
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
