// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_linux_web_app_site_config_application_stack.dart';
import 'get_linux_web_app_site_config_auto_heal_setting.dart';
import 'get_linux_web_app_site_config_cor.dart';
import 'get_linux_web_app_site_config_ip_restriction.dart';
import 'get_linux_web_app_site_config_scm_ip_restriction.dart';

class const GetLinuxWebAppSiteConfig({
  /// Is this Linux Web App is Always On enabled.
  required final pulumi.Input<bool> alwaysOn,

  /// The ID of the APIM configuration for this Linux Web App.
  required final pulumi.Input<String> apiDefinitionUrl,

  /// The ID of the API Management API for this Linux Web App.
  required final pulumi.Input<String> apiManagementApiId,

  /// The command line used to launch this app.
  required final pulumi.Input<String> appCommandLine,

  /// A `applicationStack` block as defined above.
  required final pulumi.Input<List<GetLinuxWebAppSiteConfigApplicationStack>>
  applicationStacks,

  /// A `autoHealSetting` block as defined above.
  required final pulumi.Input<List<GetLinuxWebAppSiteConfigAutoHealSetting>>
  autoHealSettings,

  /// The Client ID of the Managed Service Identity used for connections to the Azure Container Registry.
  required final pulumi.Input<String> containerRegistryManagedIdentityClientId,

  /// Do connections for Azure Container Registry use Managed Identity.
  required final pulumi.Input<bool> containerRegistryUseManagedIdentity,

  /// A `cors` block as defined above.
  required final pulumi.Input<List<GetLinuxWebAppSiteConfigCor>> cors,

  /// The list of Default Documents for the Linux Web App.
  required final pulumi.Input<List<String>> defaultDocuments,

  /// Is Detailed Error Logging enabled.
  required final pulumi.Input<bool> detailedErrorLoggingEnabled,

  /// The State of FTP / FTPS service.
  required final pulumi.Input<String> ftpsState,

  /// The amount of time in minutes that a node can be unhealthy before being removed from the load balancer.
  required final pulumi.Input<int> healthCheckEvictionTimeInMin,

  /// The path to the Health Check endpoint.
  required final pulumi.Input<String> healthCheckPath,

  /// Is HTTP2.0 enabled.
  required final pulumi.Input<bool> http2Enabled,

  /// The Default action for traffic that does not match any `ipRestriction` rule.
  required final pulumi.Input<String> ipRestrictionDefaultAction,

  /// A `ipRestriction` block as defined above.
  required final pulumi.Input<List<GetLinuxWebAppSiteConfigIpRestriction>>
  ipRestrictions,

  /// The `LinuxFXVersion` string.
  required final pulumi.Input<String> linuxFxVersion,

  /// The site Load Balancing Mode.
  required final pulumi.Input<String> loadBalancingMode,

  /// Is the Local MySQL enabled.
  required final pulumi.Input<bool> localMysqlEnabled,

  /// The Managed Pipeline Mode.
  required final pulumi.Input<String> managedPipelineMode,
  required final pulumi.Input<String> minimumTlsCipherSuite,

  /// The Minimum version of TLS for requests.
  required final pulumi.Input<String> minimumTlsVersion,

  /// Is Remote Debugging enabled.
  required final pulumi.Input<bool> remoteDebuggingEnabled,

  /// The Remote Debugging Version.
  required final pulumi.Input<String> remoteDebuggingVersion,

  /// The Default action for traffic that does not match any `scmIpRestriction` rule.
  required final pulumi.Input<String> scmIpRestrictionDefaultAction,

  /// A `scmIpRestriction` block as defined above.
  required final pulumi.Input<List<GetLinuxWebAppSiteConfigScmIpRestriction>>
  scmIpRestrictions,

  /// The Minimum version of TLS for requests to SCM.
  required final pulumi.Input<String> scmMinimumTlsVersion,

  /// The Source Control Management Type in use.
  required final pulumi.Input<String> scmType,

  /// Is the Linux Web App `ipRestriction` configuration used for the SCM also.
  required final pulumi.Input<bool> scmUseMainIpRestriction,

  /// Does the Linux Web App use a 32-bit worker.
  required final pulumi.Input<bool> use32BitWorker,

  /// Are all outbound traffic to NAT Gateways, Network Security Groups and User Defined Routes applied?
  required final pulumi.Input<bool> vnetRouteAllEnabled,

  /// Are Web Sockets enabled?
  required final pulumi.Input<bool> websocketsEnabled,

  /// The number of Workers for this Linux App Service.
  required final pulumi.Input<int> workerCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysOn': alwaysOn,
      'apiDefinitionUrl': apiDefinitionUrl,
      'apiManagementApiId': apiManagementApiId,
      'appCommandLine': appCommandLine,
      'applicationStacks':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppSiteConfigApplicationStack>,
            List<Map<String, dynamic>>
          >(
            applicationStacks,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppSiteConfigApplicationStack,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoHealSettings':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppSiteConfigAutoHealSetting>,
            List<Map<String, dynamic>>
          >(
            autoHealSettings,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppSiteConfigAutoHealSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'containerRegistryManagedIdentityClientId':
          containerRegistryManagedIdentityClientId,
      'containerRegistryUseManagedIdentity':
          containerRegistryUseManagedIdentity,
      'cors':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppSiteConfigCor>,
            List<Map<String, dynamic>>
          >(
            cors,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppSiteConfigCor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultDocuments': defaultDocuments,
      'detailedErrorLoggingEnabled': detailedErrorLoggingEnabled,
      'ftpsState': ftpsState,
      'healthCheckEvictionTimeInMin': healthCheckEvictionTimeInMin,
      'healthCheckPath': healthCheckPath,
      'http2Enabled': http2Enabled,
      'ipRestrictionDefaultAction': ipRestrictionDefaultAction,
      'ipRestrictions':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppSiteConfigIpRestriction>,
            List<Map<String, dynamic>>
          >(
            ipRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppSiteConfigIpRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'linuxFxVersion': linuxFxVersion,
      'loadBalancingMode': loadBalancingMode,
      'localMysqlEnabled': localMysqlEnabled,
      'managedPipelineMode': managedPipelineMode,
      'minimumTlsCipherSuite': minimumTlsCipherSuite,
      'minimumTlsVersion': minimumTlsVersion,
      'remoteDebuggingEnabled': remoteDebuggingEnabled,
      'remoteDebuggingVersion': remoteDebuggingVersion,
      'scmIpRestrictionDefaultAction': scmIpRestrictionDefaultAction,
      'scmIpRestrictions':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppSiteConfigScmIpRestriction>,
            List<Map<String, dynamic>>
          >(
            scmIpRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppSiteConfigScmIpRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scmMinimumTlsVersion': scmMinimumTlsVersion,
      'scmType': scmType,
      'scmUseMainIpRestriction': scmUseMainIpRestriction,
      'use32BitWorker': use32BitWorker,
      'vnetRouteAllEnabled': vnetRouteAllEnabled,
      'websocketsEnabled': websocketsEnabled,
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
      applicationStacks: pulumi.decodeInput(
        map['applicationStacks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppSiteConfigApplicationStack.fromMap,
        ),
      ),
      autoHealSettings: pulumi.decodeInput(
        map['autoHealSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppSiteConfigAutoHealSetting.fromMap,
        ),
      ),
      containerRegistryManagedIdentityClientId: pulumi.decodeInput(
        map['containerRegistryManagedIdentityClientId'],
        pulumi.decodeString,
      ),
      containerRegistryUseManagedIdentity: pulumi.decodeInput(
        map['containerRegistryUseManagedIdentity'],
        pulumi.decodeBool,
      ),
      cors: pulumi.decodeInput(
        map['cors'],
        (value) =>
            pulumi.decodeObjectList(value, GetLinuxWebAppSiteConfigCor.fromMap),
      ),
      defaultDocuments: pulumi.decodeInput(
        map['defaultDocuments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      detailedErrorLoggingEnabled: pulumi.decodeInput(
        map['detailedErrorLoggingEnabled'],
        pulumi.decodeBool,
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
          GetLinuxWebAppSiteConfigIpRestriction.fromMap,
        ),
      ),
      linuxFxVersion: pulumi.decodeInput(
        map['linuxFxVersion'],
        pulumi.decodeString,
      ),
      loadBalancingMode: pulumi.decodeInput(
        map['loadBalancingMode'],
        pulumi.decodeString,
      ),
      localMysqlEnabled: pulumi.decodeInput(
        map['localMysqlEnabled'],
        pulumi.decodeBool,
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
      remoteDebuggingEnabled: pulumi.decodeInput(
        map['remoteDebuggingEnabled'],
        pulumi.decodeBool,
      ),
      remoteDebuggingVersion: pulumi.decodeInput(
        map['remoteDebuggingVersion'],
        pulumi.decodeString,
      ),
      scmIpRestrictionDefaultAction: pulumi.decodeInput(
        map['scmIpRestrictionDefaultAction'],
        pulumi.decodeString,
      ),
      scmIpRestrictions: pulumi.decodeInput(
        map['scmIpRestrictions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppSiteConfigScmIpRestriction.fromMap,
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
      workerCount: pulumi.decodeInput(map['workerCount'], pulumi.decodeInt),
    );
  }
}
