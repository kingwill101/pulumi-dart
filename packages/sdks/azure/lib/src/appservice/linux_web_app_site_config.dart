// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_web_app_site_config_application_stack.dart';
import 'linux_web_app_site_config_auto_heal_setting.dart';
import 'linux_web_app_site_config_cors.dart';
import 'linux_web_app_site_config_ip_restriction.dart';
import 'linux_web_app_site_config_scm_ip_restriction.dart';

class const LinuxWebAppSiteConfig({
  /// If this Linux Web App is Always On enabled. Defaults to `true`.
  ///
  /// &gt; **Note:** `alwaysOn` must be explicitly set to `false` when using `Free`, `F1`, `D1`, or `Shared` Service Plans.
  final pulumi.Input<bool?>? alwaysOn,

  /// The URL to the API Definition for this Linux Web App.
  final pulumi.Input<String?>? apiDefinitionUrl,

  /// The API Management API ID this Linux Web App is associated with.
  final pulumi.Input<String?>? apiManagementApiId,

  /// The App command line to launch.
  final pulumi.Input<String?>? appCommandLine,

  /// A `applicationStack` block as defined above.
  final pulumi.Input<LinuxWebAppSiteConfigApplicationStack?>? applicationStack,

  /// A `autoHealSetting` block as defined above. Required with `autoHeal`.
  final pulumi.Input<LinuxWebAppSiteConfigAutoHealSetting?>? autoHealSetting,

  /// The Client ID of the Managed Service Identity to use for connections to the Azure Container Registry.
  final pulumi.Input<String?>? containerRegistryManagedIdentityClientId,

  /// Should connections for Azure Container Registry use Managed Identity.
  final pulumi.Input<bool?>? containerRegistryUseManagedIdentity,

  /// A `cors` block as defined above.
  final pulumi.Input<LinuxWebAppSiteConfigCors?>? cors,

  /// Specifies a list of Default Documents for the Linux Web App.
  final pulumi.Input<List<String>?>? defaultDocuments,
  final pulumi.Input<bool?>? detailedErrorLoggingEnabled,

  /// The State of FTP / FTPS service. Possible values include `AllAllowed`, `FtpsOnly`, and `Disabled`. Defaults to `Disabled`.
  ///
  /// &gt; **Note:** Azure defaults this value to `AllAllowed`, however, in the interests of security Terraform will default this to `Disabled` to ensure the user makes a conscious choice to enable it.
  final pulumi.Input<String?>? ftpsState,

  /// The amount of time in minutes that a node can be unhealthy before being removed from the load balancer. Possible values are between `2` and `10`. Only valid in conjunction with `healthCheckPath`.
  final pulumi.Input<int?>? healthCheckEvictionTimeInMin,

  /// The path to the Health Check.
  final pulumi.Input<String?>? healthCheckPath,

  /// Should the HTTP2 be enabled?
  final pulumi.Input<bool?>? http2Enabled,

  /// The Default action for traffic that does not match any `ipRestriction` rule. possible values include `Allow` and `Deny`. Defaults to `Allow`.
  final pulumi.Input<String?>? ipRestrictionDefaultAction,

  /// One or more `ipRestriction` blocks as defined above.
  final pulumi.Input<List<LinuxWebAppSiteConfigIpRestriction>?>? ipRestrictions,
  final pulumi.Input<String?>? linuxFxVersion,

  /// The Site load balancing. Possible values include: `WeightedRoundRobin`, `LeastRequests`, `LeastResponseTime`, `WeightedTotalTraffic`, `RequestHash`, `PerSiteRoundRobin`. Defaults to `LeastRequests` if omitted.
  final pulumi.Input<String?>? loadBalancingMode,

  /// Use Local MySQL. Defaults to `false`.
  final pulumi.Input<bool?>? localMysqlEnabled,

  /// Managed pipeline mode. Possible values include `Integrated`, and `Classic`. Defaults to `Integrated`.
  final pulumi.Input<String?>? managedPipelineMode,

  /// The configures the minimum cipher suite of TLS required for SSL requests. Possible values include: `TLS_AES_128_GCM_SHA256`,`TLS_AES_256_GCM_SHA384"`,`TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA256"`,`TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256"`,`TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384"`,`TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA"`,`TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256"`,`TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256"`,`TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA"`,`TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384"`,`TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384"`, `TLS_RSA_WITH_AES_128_CBC_SHA"`,`TLS_RSA_WITH_AES_128_CBC_SHA256"`,`TLS_RSA_WITH_AES_128_GCM_SHA256"`,`TLS_RSA_WITH_AES_256_CBC_SHA"`,`TLS_RSA_WITH_AES_256_CBC_SHA256"`,`TLS_RSA_WITH_AES_256_GCM_SHA384"`.
  final pulumi.Input<String?>? minimumTlsCipherSuite,

  /// The configures the minimum version of TLS required for SSL requests. Possible values include: `1.0`, `1.1`, `1.2` and `1.3`. Defaults to `1.2`.
  final pulumi.Input<String?>? minimumTlsVersion,

  /// Should Remote Debugging be enabled? Defaults to `false`.
  final pulumi.Input<bool?>? remoteDebuggingEnabled,

  /// The Remote Debugging Version. Currently only `VS2022` is supported.
  final pulumi.Input<String?>? remoteDebuggingVersion,

  /// The Default action for traffic that does not match any `scmIpRestriction` rule. possible values include `Allow` and `Deny`. Defaults to `Allow`.
  final pulumi.Input<String?>? scmIpRestrictionDefaultAction,

  /// One or more `scmIpRestriction` blocks as defined above.
  final pulumi.Input<List<LinuxWebAppSiteConfigScmIpRestriction>?>?
  scmIpRestrictions,

  /// The configures the minimum version of TLS required for SSL requests to the SCM site Possible values are `1.0`, `1.1`, `1.2` and `1.3`. Defaults to `1.2`.
  final pulumi.Input<String?>? scmMinimumTlsVersion,
  final pulumi.Input<String?>? scmType,

  /// Should the Linux Web App `ipRestriction` configuration be used for the SCM also.
  final pulumi.Input<bool?>? scmUseMainIpRestriction,

  /// Should the Linux Web App use a 32-bit worker? Defaults to `true`.
  final pulumi.Input<bool?>? use32BitWorker,

  /// Should all outbound traffic have NAT Gateways, Network Security Groups and User Defined Routes applied? Defaults to `false`.
  final pulumi.Input<bool?>? vnetRouteAllEnabled,

  /// Should Web Sockets be enabled? Defaults to `false`.
  final pulumi.Input<bool?>? websocketsEnabled,

  /// The number of Workers for this Linux App Service.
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
            LinuxWebAppSiteConfigApplicationStack,
            Map<String, dynamic>
          >(applicationStack, (value) => value.toMap()),
      'autoHealSetting':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppSiteConfigAutoHealSetting,
            Map<String, dynamic>
          >(autoHealSetting, (value) => value.toMap()),
      'containerRegistryManagedIdentityClientId':
          ?containerRegistryManagedIdentityClientId,
      'containerRegistryUseManagedIdentity':
          ?containerRegistryUseManagedIdentity,
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppSiteConfigCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'defaultDocuments': ?defaultDocuments,
      'detailedErrorLoggingEnabled': ?detailedErrorLoggingEnabled,
      'ftpsState': ?ftpsState,
      'healthCheckEvictionTimeInMin': ?healthCheckEvictionTimeInMin,
      'healthCheckPath': ?healthCheckPath,
      'http2Enabled': ?http2Enabled,
      'ipRestrictionDefaultAction': ?ipRestrictionDefaultAction,
      'ipRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxWebAppSiteConfigIpRestriction>,
            List<Map<String, dynamic>>
          >(
            ipRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxWebAppSiteConfigIpRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'linuxFxVersion': ?linuxFxVersion,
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
            List<LinuxWebAppSiteConfigScmIpRestriction>,
            List<Map<String, dynamic>>
          >(
            scmIpRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxWebAppSiteConfigScmIpRestriction,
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
      applicationStack: pulumi.decodeOptionalObjectInput(
        map['applicationStack'],
        LinuxWebAppSiteConfigApplicationStack.fromMap,
      ),
      autoHealSetting: pulumi.decodeOptionalObjectInput(
        map['autoHealSetting'],
        LinuxWebAppSiteConfigAutoHealSetting.fromMap,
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
        LinuxWebAppSiteConfigCors.fromMap,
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
          LinuxWebAppSiteConfigIpRestriction.fromMap,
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
          LinuxWebAppSiteConfigScmIpRestriction.fromMap,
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
