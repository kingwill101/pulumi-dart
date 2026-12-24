// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_web_app_slot_site_config_application_stack.dart';
import 'windows_web_app_slot_site_config_auto_heal_setting.dart';
import 'windows_web_app_slot_site_config_cors.dart';
import 'windows_web_app_slot_site_config_handler_mapping.dart';
import 'windows_web_app_slot_site_config_ip_restriction.dart';
import 'windows_web_app_slot_site_config_scm_ip_restriction.dart';
import 'windows_web_app_slot_site_config_virtual_application.dart';

class const WindowsWebAppSlotSiteConfig({
  /// If this Windows Web App Slot is Always On enabled. Defaults to `true`.
  final pulumi.Input<bool?>? alwaysOn,

  /// The URL to the API Definition for this Windows Web App Slot.
  final pulumi.Input<String?>? apiDefinitionUrl,

  /// The API Management API ID this Windows Web App Slot os associated with.
  final pulumi.Input<String?>? apiManagementApiId,

  /// The App command line to launch.
  final pulumi.Input<String?>? appCommandLine,

  /// A `applicationStack` block as defined above.
  final pulumi.Input<WindowsWebAppSlotSiteConfigApplicationStack?>?
  applicationStack,

  /// A `autoHealSetting` block as defined above. Required with `autoHeal`.
  final pulumi.Input<WindowsWebAppSlotSiteConfigAutoHealSetting?>?
  autoHealSetting,

  /// The Windows Web App Slot Name to automatically swap to when deployment to that slot is successfully completed.
  ///
  /// &gt; **Note:** This must be a valid slot name on the target Windows Web App Slot.
  final pulumi.Input<String?>? autoSwapSlotName,

  /// The Client ID of the Managed Service Identity to use for connections to the Azure Container Registry.
  final pulumi.Input<String?>? containerRegistryManagedIdentityClientId,

  /// Should connections for Azure Container Registry use Managed Identity.
  final pulumi.Input<bool?>? containerRegistryUseManagedIdentity,

  /// A `cors` block as defined above.
  final pulumi.Input<WindowsWebAppSlotSiteConfigCors?>? cors,

  /// Specifies a list of Default Documents for the Windows Web App Slot.
  final pulumi.Input<List<String>?>? defaultDocuments,
  final pulumi.Input<bool?>? detailedErrorLoggingEnabled,

  /// The State of FTP / FTPS service. Possible values include: `AllAllowed`, `FtpsOnly`, `Disabled`. Defaults to `Disabled`.
  ///
  /// &gt; **Note:** Azure defaults this value to `AllAllowed`, however, in the interests of security Terraform will default this to `Disabled` to ensure the user makes a conscious choice to enable it.
  final pulumi.Input<String?>? ftpsState,

  /// One or more `handlerMapping` blocks as defined below.
  final pulumi.Input<List<WindowsWebAppSlotSiteConfigHandlerMapping>?>?
  handlerMappings,

  /// The amount of time in minutes that a node can be unhealthy before being removed from the load balancer. Possible values are between `2` and `10`. Only valid in conjunction with `healthCheckPath`.
  final pulumi.Input<int?>? healthCheckEvictionTimeInMin,

  /// The path to the Health Check.
  final pulumi.Input<String?>? healthCheckPath,

  /// Should the HTTP2 be enabled?
  final pulumi.Input<bool?>? http2Enabled,

  /// The Default action for traffic that does not match any `ipRestriction` rule. possible values include `Allow` and `Deny`. Defaults to `Allow`.
  final pulumi.Input<String?>? ipRestrictionDefaultAction,

  /// One or more `ipRestriction` blocks as defined above.
  final pulumi.Input<List<WindowsWebAppSlotSiteConfigIpRestriction>?>?
  ipRestrictions,

  /// The Site load balancing. Possible values include: `WeightedRoundRobin`, `LeastRequests`, `LeastResponseTime`, `WeightedTotalTraffic`, `RequestHash`, `PerSiteRoundRobin`. Defaults to `LeastRequests` if omitted.
  final pulumi.Input<String?>? loadBalancingMode,

  /// Use Local MySQL. Defaults to `false`.
  final pulumi.Input<bool?>? localMysqlEnabled,

  /// Managed pipeline mode. Possible values include: `Integrated`, `Classic`. Defaults to `Integrated`.
  final pulumi.Input<String?>? managedPipelineMode,

  /// The configures the minimum cipher suite of TLS required for SSL requests. Possible values include: `TLS_AES_128_GCM_SHA256`,`TLS_AES_256_GCM_SHA384"`,`TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA256"`,`TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256"`,`TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384"`,`TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA"`,`TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256"`,`TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256"`,`TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA"`,`TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384"`,`TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384"`, `TLS_RSA_WITH_AES_128_CBC_SHA"`,`TLS_RSA_WITH_AES_128_CBC_SHA256"`,`TLS_RSA_WITH_AES_128_GCM_SHA256"`,`TLS_RSA_WITH_AES_256_CBC_SHA"`,`TLS_RSA_WITH_AES_256_CBC_SHA256"`,`TLS_RSA_WITH_AES_256_GCM_SHA384"`.
  final pulumi.Input<String?>? minimumTlsCipherSuite,

  /// The configures the minimum version of TLS required for SSL requests. Possible values are `1.1`, `1.3`, `1.2` and `1.0`. Defaults to `1.2`.
  final pulumi.Input<String?>? minimumTlsVersion,

  /// Should Remote Debugging be enabled. Defaults to `false`.
  final pulumi.Input<bool?>? remoteDebuggingEnabled,

  /// The Remote Debugging Version. Currently only `VS2022` is supported.
  final pulumi.Input<String?>? remoteDebuggingVersion,

  /// The Default action for traffic that does not match any `scmIpRestriction` rule. possible values include `Allow` and `Deny`. Defaults to `Allow`.
  final pulumi.Input<String?>? scmIpRestrictionDefaultAction,

  /// One or more `scmIpRestriction` blocks as defined above.
  final pulumi.Input<List<WindowsWebAppSlotSiteConfigScmIpRestriction>?>?
  scmIpRestrictions,

  /// The configures the minimum version of TLS required for SSL requests to the SCM site Possible values are `1.1`, `1.3`, `1.2` and `1.0`. Defaults to `1.2`.
  final pulumi.Input<String?>? scmMinimumTlsVersion,
  final pulumi.Input<String?>? scmType,

  /// Should the Windows Web App Slot `ipRestriction` configuration be used for the SCM also.
  final pulumi.Input<bool?>? scmUseMainIpRestriction,

  /// Should the Windows Web App Slot use a 32-bit worker. The default value varies from different service plans.
  final pulumi.Input<bool?>? use32BitWorker,

  /// One or more `virtualApplication` blocks as defined below.
  final pulumi.Input<List<WindowsWebAppSlotSiteConfigVirtualApplication>?>?
  virtualApplications,

  /// Should all outbound traffic to have NAT Gateways, Network Security Groups and User Defined Routes applied? Defaults to `false`.
  final pulumi.Input<bool?>? vnetRouteAllEnabled,

  /// Should Web Sockets be enabled. Defaults to `false`.
  final pulumi.Input<bool?>? websocketsEnabled,
  final pulumi.Input<String?>? windowsFxVersion,

  /// The number of Workers for this Windows App Service Slot.
  final pulumi.Input<int?>? workerCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysOn': ?alwaysOn,
      'apiDefinitionUrl': ?apiDefinitionUrl,
      'apiManagementApiId': ?apiManagementApiId,
      'appCommandLine': ?appCommandLine,
      'applicationStack':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsWebAppSlotSiteConfigApplicationStack,
            Map<String, dynamic>
          >(applicationStack, (value) => value.toMap()),
      'autoHealSetting':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsWebAppSlotSiteConfigAutoHealSetting,
            Map<String, dynamic>
          >(autoHealSetting, (value) => value.toMap()),
      'autoSwapSlotName': ?autoSwapSlotName,
      'containerRegistryManagedIdentityClientId':
          ?containerRegistryManagedIdentityClientId,
      'containerRegistryUseManagedIdentity':
          ?containerRegistryUseManagedIdentity,
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsWebAppSlotSiteConfigCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'defaultDocuments': ?defaultDocuments,
      'detailedErrorLoggingEnabled': ?detailedErrorLoggingEnabled,
      'ftpsState': ?ftpsState,
      'handlerMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<WindowsWebAppSlotSiteConfigHandlerMapping>,
            List<Map<String, dynamic>>
          >(
            handlerMappings,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsWebAppSlotSiteConfigHandlerMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'healthCheckEvictionTimeInMin': ?healthCheckEvictionTimeInMin,
      'healthCheckPath': ?healthCheckPath,
      'http2Enabled': ?http2Enabled,
      'ipRestrictionDefaultAction': ?ipRestrictionDefaultAction,
      'ipRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            List<WindowsWebAppSlotSiteConfigIpRestriction>,
            List<Map<String, dynamic>>
          >(
            ipRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsWebAppSlotSiteConfigIpRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancingMode': ?loadBalancingMode,
      'localMysqlEnabled': ?localMysqlEnabled,
      'managedPipelineMode': ?managedPipelineMode,
      'minimumTlsCipherSuite': ?minimumTlsCipherSuite,
      'minimumTlsVersion': ?minimumTlsVersion,
      'remoteDebuggingEnabled': ?remoteDebuggingEnabled,
      'remoteDebuggingVersion': ?remoteDebuggingVersion,
      'scmIpRestrictionDefaultAction': ?scmIpRestrictionDefaultAction,
      'scmIpRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            List<WindowsWebAppSlotSiteConfigScmIpRestriction>,
            List<Map<String, dynamic>>
          >(
            scmIpRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsWebAppSlotSiteConfigScmIpRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scmMinimumTlsVersion': ?scmMinimumTlsVersion,
      'scmType': ?scmType,
      'scmUseMainIpRestriction': ?scmUseMainIpRestriction,
      'use32BitWorker': ?use32BitWorker,
      'virtualApplications':
          ?pulumi.Input.mapOptionalInputValue<
            List<WindowsWebAppSlotSiteConfigVirtualApplication>,
            List<Map<String, dynamic>>
          >(
            virtualApplications,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsWebAppSlotSiteConfigVirtualApplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vnetRouteAllEnabled': ?vnetRouteAllEnabled,
      'websocketsEnabled': ?websocketsEnabled,
      'windowsFxVersion': ?windowsFxVersion,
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
      applicationStack: pulumi.decodeOptionalObjectInput(
        map['applicationStack'],
        WindowsWebAppSlotSiteConfigApplicationStack.fromMap,
      ),
      autoHealSetting: pulumi.decodeOptionalObjectInput(
        map['autoHealSetting'],
        WindowsWebAppSlotSiteConfigAutoHealSetting.fromMap,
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
        WindowsWebAppSlotSiteConfigCors.fromMap,
      ),
      defaultDocuments: pulumi.decodeOptionalInput(
        map['defaultDocuments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      detailedErrorLoggingEnabled: pulumi.decodeOptionalInput(
        map['detailedErrorLoggingEnabled'],
        pulumi.decodeBool,
      ),
      ftpsState: pulumi.decodeOptionalInput(
        map['ftpsState'],
        pulumi.decodeString,
      ),
      handlerMappings: pulumi.decodeOptionalInput(
        map['handlerMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          WindowsWebAppSlotSiteConfigHandlerMapping.fromMap,
        ),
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
          WindowsWebAppSlotSiteConfigIpRestriction.fromMap,
        ),
      ),
      loadBalancingMode: pulumi.decodeOptionalInput(
        map['loadBalancingMode'],
        pulumi.decodeString,
      ),
      localMysqlEnabled: pulumi.decodeOptionalInput(
        map['localMysqlEnabled'],
        pulumi.decodeBool,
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
      remoteDebuggingEnabled: pulumi.decodeOptionalInput(
        map['remoteDebuggingEnabled'],
        pulumi.decodeBool,
      ),
      remoteDebuggingVersion: pulumi.decodeOptionalInput(
        map['remoteDebuggingVersion'],
        pulumi.decodeString,
      ),
      scmIpRestrictionDefaultAction: pulumi.decodeOptionalInput(
        map['scmIpRestrictionDefaultAction'],
        pulumi.decodeString,
      ),
      scmIpRestrictions: pulumi.decodeOptionalInput(
        map['scmIpRestrictions'],
        (value) => pulumi.decodeObjectList(
          value,
          WindowsWebAppSlotSiteConfigScmIpRestriction.fromMap,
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
      virtualApplications: pulumi.decodeOptionalInput(
        map['virtualApplications'],
        (value) => pulumi.decodeObjectList(
          value,
          WindowsWebAppSlotSiteConfigVirtualApplication.fromMap,
        ),
      ),
      vnetRouteAllEnabled: pulumi.decodeOptionalInput(
        map['vnetRouteAllEnabled'],
        pulumi.decodeBool,
      ),
      websocketsEnabled: pulumi.decodeOptionalInput(
        map['websocketsEnabled'],
        pulumi.decodeBool,
      ),
      windowsFxVersion: pulumi.decodeOptionalInput(
        map['windowsFxVersion'],
        pulumi.decodeString,
      ),
      workerCount: pulumi.decodeOptionalInput(
        map['workerCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
