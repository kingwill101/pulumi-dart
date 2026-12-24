// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_windows_function_app_site_config_app_service_log.dart';
import 'get_windows_function_app_site_config_application_stack.dart';
import 'get_windows_function_app_site_config_cor.dart';
import 'get_windows_function_app_site_config_ip_restriction.dart';
import 'get_windows_function_app_site_config_scm_ip_restriction.dart';

class const GetWindowsFunctionAppSiteConfig({
  /// Is this Windows Function App Always On?.
  required final pulumi.Input<bool> alwaysOn,

  /// The URL of the API definition that describes this Windows Function App.
  required final pulumi.Input<String> apiDefinitionUrl,

  /// The ID of the API Management API for this Windows Function App.
  required final pulumi.Input<String> apiManagementApiId,

  /// The App command line to launch.
  required final pulumi.Input<String> appCommandLine,

  /// The number of workers this function app can scale out to.
  required final pulumi.Input<int> appScaleLimit,

  /// A `appServiceLogs` block as defined above.
  required final pulumi.Input<
    List<GetWindowsFunctionAppSiteConfigAppServiceLog>
  >
  appServiceLogs,

  /// The Connection String for linking the Windows Function App to Application Insights.
  required final pulumi.Input<String> applicationInsightsConnectionString,

  /// The Instrumentation Key for connecting the Windows Function App to Application Insights.
  required final pulumi.Input<String> applicationInsightsKey,

  /// A `applicationStack` block as defined above.
  required final pulumi.Input<
    List<GetWindowsFunctionAppSiteConfigApplicationStack>
  >
  applicationStacks,

  /// A `cors` block as defined above.
  required final pulumi.Input<List<GetWindowsFunctionAppSiteConfigCor>> cors,

  /// A list of Default Documents for the Windows Web App.
  required final pulumi.Input<List<String>> defaultDocuments,

  /// Is detailed error logging enabled?
  required final pulumi.Input<bool> detailedErrorLoggingEnabled,

  /// The number of minimum instances for this Windows Function App.
  required final pulumi.Input<int> elasticInstanceMinimum,

  /// State of FTP / FTPS service for this Windows Function App.
  required final pulumi.Input<String> ftpsState,

  /// The amount of time in minutes that a node can be unhealthy before being removed from the load balancer.
  required final pulumi.Input<int> healthCheckEvictionTimeInMin,

  /// The path to be checked for this Windows Function App health.
  required final pulumi.Input<String> healthCheckPath,

  /// Is the HTTP2 protocol enabled?
  required final pulumi.Input<bool> http2Enabled,

  /// The Default action for traffic that does not match any `ipRestriction` rule.
  required final pulumi.Input<String> ipRestrictionDefaultAction,

  /// One or more `ipRestriction` blocks as defined above.
  required final pulumi.Input<
    List<GetWindowsFunctionAppSiteConfigIpRestriction>
  >
  ipRestrictions,

  /// The Site load balancing mode.
  required final pulumi.Input<String> loadBalancingMode,

  /// The Managed pipeline mode.
  required final pulumi.Input<String> managedPipelineMode,
  required final pulumi.Input<String> minimumTlsCipherSuite,

  /// The minimum version of TLS required for SSL requests.
  required final pulumi.Input<String> minimumTlsVersion,

  /// The number of pre-warmed instances for this Windows Function App.
  required final pulumi.Input<int> preWarmedInstanceCount,

  /// Is Remote Debugging enabled?
  required final pulumi.Input<bool> remoteDebuggingEnabled,

  /// The Remote Debugging Version.
  required final pulumi.Input<String> remoteDebuggingVersion,

  /// Is Scale Monitoring of the Functions Runtime enabled?
  required final pulumi.Input<bool> runtimeScaleMonitoringEnabled,

  /// The Default action for traffic that does not match any `scmIpRestriction` rule.
  required final pulumi.Input<String> scmIpRestrictionDefaultAction,

  /// One or more `scmIpRestriction` blocks as defined above.
  required final pulumi.Input<
    List<GetWindowsFunctionAppSiteConfigScmIpRestriction>
  >
  scmIpRestrictions,

  /// The minimum version of TLS required for SSL requests to the SCM site.
  required final pulumi.Input<String> scmMinimumTlsVersion,

  /// The SCM type.
  required final pulumi.Input<String> scmType,

  /// Is the `ipRestriction` configuration used for the SCM?.
  required final pulumi.Input<bool> scmUseMainIpRestriction,

  /// Is the Windows Function App using a 32-bit worker process?
  required final pulumi.Input<bool> use32BitWorker,

  /// Are all outbound traffic to NAT Gateways, Network Security Groups and User Defined Routes applied?
  required final pulumi.Input<bool> vnetRouteAllEnabled,

  /// Are Web Sockets enabled?
  required final pulumi.Input<bool> websocketsEnabled,

  /// The Windows FX version.
  required final pulumi.Input<String> windowsFxVersion,

  /// The number of Workers for this Windows Function App.
  required final pulumi.Input<int> workerCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysOn': alwaysOn,
      'apiDefinitionUrl': apiDefinitionUrl,
      'apiManagementApiId': apiManagementApiId,
      'appCommandLine': appCommandLine,
      'appScaleLimit': appScaleLimit,
      'appServiceLogs':
          pulumi.Input.mapInputValue<
            List<GetWindowsFunctionAppSiteConfigAppServiceLog>,
            List<Map<String, dynamic>>
          >(
            appServiceLogs,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsFunctionAppSiteConfigAppServiceLog,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'applicationInsightsConnectionString':
          applicationInsightsConnectionString,
      'applicationInsightsKey': applicationInsightsKey,
      'applicationStacks':
          pulumi.Input.mapInputValue<
            List<GetWindowsFunctionAppSiteConfigApplicationStack>,
            List<Map<String, dynamic>>
          >(
            applicationStacks,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsFunctionAppSiteConfigApplicationStack,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cors':
          pulumi.Input.mapInputValue<
            List<GetWindowsFunctionAppSiteConfigCor>,
            List<Map<String, dynamic>>
          >(
            cors,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsFunctionAppSiteConfigCor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultDocuments': defaultDocuments,
      'detailedErrorLoggingEnabled': detailedErrorLoggingEnabled,
      'elasticInstanceMinimum': elasticInstanceMinimum,
      'ftpsState': ftpsState,
      'healthCheckEvictionTimeInMin': healthCheckEvictionTimeInMin,
      'healthCheckPath': healthCheckPath,
      'http2Enabled': http2Enabled,
      'ipRestrictionDefaultAction': ipRestrictionDefaultAction,
      'ipRestrictions':
          pulumi.Input.mapInputValue<
            List<GetWindowsFunctionAppSiteConfigIpRestriction>,
            List<Map<String, dynamic>>
          >(
            ipRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsFunctionAppSiteConfigIpRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancingMode': loadBalancingMode,
      'managedPipelineMode': managedPipelineMode,
      'minimumTlsCipherSuite': minimumTlsCipherSuite,
      'minimumTlsVersion': minimumTlsVersion,
      'preWarmedInstanceCount': preWarmedInstanceCount,
      'remoteDebuggingEnabled': remoteDebuggingEnabled,
      'remoteDebuggingVersion': remoteDebuggingVersion,
      'runtimeScaleMonitoringEnabled': runtimeScaleMonitoringEnabled,
      'scmIpRestrictionDefaultAction': scmIpRestrictionDefaultAction,
      'scmIpRestrictions':
          pulumi.Input.mapInputValue<
            List<GetWindowsFunctionAppSiteConfigScmIpRestriction>,
            List<Map<String, dynamic>>
          >(
            scmIpRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsFunctionAppSiteConfigScmIpRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scmMinimumTlsVersion': scmMinimumTlsVersion,
      'scmType': scmType,
      'scmUseMainIpRestriction': scmUseMainIpRestriction,
      'use32BitWorker': use32BitWorker,
      'vnetRouteAllEnabled': vnetRouteAllEnabled,
      'websocketsEnabled': websocketsEnabled,
      'windowsFxVersion': windowsFxVersion,
      'workerCount': workerCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alwaysOn: pulumi.decodeInput(map['alwaysOn'], pulumi.decodeBool),
      apiDefinitionUrl: pulumi.decodeInput(
        map['apiDefinitionUrl'],
        pulumi.decodeString,
      ),
      apiManagementApiId: pulumi.decodeInput(
        map['apiManagementApiId'],
        pulumi.decodeString,
      ),
      appCommandLine: pulumi.decodeInput(
        map['appCommandLine'],
        pulumi.decodeString,
      ),
      appScaleLimit: pulumi.decodeInput(map['appScaleLimit'], pulumi.decodeInt),
      appServiceLogs: pulumi.decodeInput(
        map['appServiceLogs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsFunctionAppSiteConfigAppServiceLog.fromMap,
        ),
      ),
      applicationInsightsConnectionString: pulumi.decodeInput(
        map['applicationInsightsConnectionString'],
        pulumi.decodeString,
      ),
      applicationInsightsKey: pulumi.decodeInput(
        map['applicationInsightsKey'],
        pulumi.decodeString,
      ),
      applicationStacks: pulumi.decodeInput(
        map['applicationStacks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsFunctionAppSiteConfigApplicationStack.fromMap,
        ),
      ),
      cors: pulumi.decodeInput(
        map['cors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsFunctionAppSiteConfigCor.fromMap,
        ),
      ),
      defaultDocuments: pulumi.decodeInput(
        map['defaultDocuments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      detailedErrorLoggingEnabled: pulumi.decodeInput(
        map['detailedErrorLoggingEnabled'],
        pulumi.decodeBool,
      ),
      elasticInstanceMinimum: pulumi.decodeInput(
        map['elasticInstanceMinimum'],
        pulumi.decodeInt,
      ),
      ftpsState: pulumi.decodeInput(map['ftpsState'], pulumi.decodeString),
      healthCheckEvictionTimeInMin: pulumi.decodeInput(
        map['healthCheckEvictionTimeInMin'],
        pulumi.decodeInt,
      ),
      healthCheckPath: pulumi.decodeInput(
        map['healthCheckPath'],
        pulumi.decodeString,
      ),
      http2Enabled: pulumi.decodeInput(map['http2Enabled'], pulumi.decodeBool),
      ipRestrictionDefaultAction: pulumi.decodeInput(
        map['ipRestrictionDefaultAction'],
        pulumi.decodeString,
      ),
      ipRestrictions: pulumi.decodeInput(
        map['ipRestrictions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsFunctionAppSiteConfigIpRestriction.fromMap,
        ),
      ),
      loadBalancingMode: pulumi.decodeInput(
        map['loadBalancingMode'],
        pulumi.decodeString,
      ),
      managedPipelineMode: pulumi.decodeInput(
        map['managedPipelineMode'],
        pulumi.decodeString,
      ),
      minimumTlsCipherSuite: pulumi.decodeInput(
        map['minimumTlsCipherSuite'],
        pulumi.decodeString,
      ),
      minimumTlsVersion: pulumi.decodeInput(
        map['minimumTlsVersion'],
        pulumi.decodeString,
      ),
      preWarmedInstanceCount: pulumi.decodeInput(
        map['preWarmedInstanceCount'],
        pulumi.decodeInt,
      ),
      remoteDebuggingEnabled: pulumi.decodeInput(
        map['remoteDebuggingEnabled'],
        pulumi.decodeBool,
      ),
      remoteDebuggingVersion: pulumi.decodeInput(
        map['remoteDebuggingVersion'],
        pulumi.decodeString,
      ),
      runtimeScaleMonitoringEnabled: pulumi.decodeInput(
        map['runtimeScaleMonitoringEnabled'],
        pulumi.decodeBool,
      ),
      scmIpRestrictionDefaultAction: pulumi.decodeInput(
        map['scmIpRestrictionDefaultAction'],
        pulumi.decodeString,
      ),
      scmIpRestrictions: pulumi.decodeInput(
        map['scmIpRestrictions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsFunctionAppSiteConfigScmIpRestriction.fromMap,
        ),
      ),
      scmMinimumTlsVersion: pulumi.decodeInput(
        map['scmMinimumTlsVersion'],
        pulumi.decodeString,
      ),
      scmType: pulumi.decodeInput(map['scmType'], pulumi.decodeString),
      scmUseMainIpRestriction: pulumi.decodeInput(
        map['scmUseMainIpRestriction'],
        pulumi.decodeBool,
      ),
      use32BitWorker: pulumi.decodeInput(
        map['use32BitWorker'],
        pulumi.decodeBool,
      ),
      vnetRouteAllEnabled: pulumi.decodeInput(
        map['vnetRouteAllEnabled'],
        pulumi.decodeBool,
      ),
      websocketsEnabled: pulumi.decodeInput(
        map['websocketsEnabled'],
        pulumi.decodeBool,
      ),
      windowsFxVersion: pulumi.decodeInput(
        map['windowsFxVersion'],
        pulumi.decodeString,
      ),
      workerCount: pulumi.decodeInput(map['workerCount'], pulumi.decodeInt),
    );
  }
}
