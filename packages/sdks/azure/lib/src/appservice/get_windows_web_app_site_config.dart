// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_windows_web_app_site_config_application_stack.dart';
import 'get_windows_web_app_site_config_auto_heal_setting.dart';
import 'get_windows_web_app_site_config_cor.dart';
import 'get_windows_web_app_site_config_handler_mapping.dart';
import 'get_windows_web_app_site_config_ip_restriction.dart';
import 'get_windows_web_app_site_config_scm_ip_restriction.dart';
import 'get_windows_web_app_site_config_virtual_application.dart';

class const GetWindowsWebAppSiteConfig({
  /// Is this Windows Web App is Always On enabled.
  required final pulumi.Input<bool> alwaysOn,

  /// The ID of the APIM configuration for this Windows Web App.
  required final pulumi.Input<String> apiDefinitionUrl,

  /// The ID of the API Management setting linked to the Windows Web App.
  required final pulumi.Input<String> apiManagementApiId,

  /// The command line used to launch this app.
  required final pulumi.Input<String> appCommandLine,

  /// A `applicationStack` block as defined above.
  required final pulumi.Input<List<GetWindowsWebAppSiteConfigApplicationStack>>
  applicationStacks,

  /// A `autoHealSetting` block as defined above.
  required final pulumi.Input<List<GetWindowsWebAppSiteConfigAutoHealSetting>>
  autoHealSettings,

  /// The Client ID of the Managed Service Identity used for connections to the Azure Container Registry.
  required final pulumi.Input<String> containerRegistryManagedIdentityClientId,

  /// Do connections for Azure Container Registry use Managed Identity.
  required final pulumi.Input<bool> containerRegistryUseManagedIdentity,

  /// A `cors` block as defined above.
  required final pulumi.Input<List<GetWindowsWebAppSiteConfigCor>> cors,

  /// The list of Default Documents for the Windows Web App.
  required final pulumi.Input<List<String>> defaultDocuments,

  /// Is Detailed Error Logging enabled.
  required final pulumi.Input<bool> detailedErrorLoggingEnabled,

  /// The State of FTP / FTPS service.
  required final pulumi.Input<String> ftpsState,

  /// A `handlerMapping` block as defined below.
  required final pulumi.Input<List<GetWindowsWebAppSiteConfigHandlerMapping>>
  handlerMappings,

  /// (Optional) The amount of time in minutes that a node can be unhealthy before being removed from the load balancer. Possible values are between `2` and `10`. Only valid in conjunction with `healthCheckPath`.
  required final pulumi.Input<int> healthCheckEvictionTimeInMin,

  /// The path to the Health Check endpoint.
  required final pulumi.Input<String> healthCheckPath,

  /// Is HTTP2.0 enabled.
  required final pulumi.Input<bool> http2Enabled,

  /// The Default action for traffic that does not match any `ipRestriction` rule.
  required final pulumi.Input<String> ipRestrictionDefaultAction,

  /// A `ipRestriction` block as defined above.
  required final pulumi.Input<List<GetWindowsWebAppSiteConfigIpRestriction>>
  ipRestrictions,

  /// The site Load Balancing Mode.
  required final pulumi.Input<String> loadBalancingMode,

  /// Is the Local MySQL enabled.
  required final pulumi.Input<bool> localMysqlEnabled,

  /// The Managed Pipeline Mode.
  required final pulumi.Input<String> managedPipelineMode,
  required final pulumi.Input<String> minimumTlsCipherSuite,

  /// The Minimum version of TLS for requests.
  required final pulumi.Input<String> minimumTlsVersion,
  required final pulumi.Input<bool> remoteDebuggingEnabled,

  /// The Remote Debugging Version.
  required final pulumi.Input<String> remoteDebuggingVersion,

  /// The Default action for traffic that does not match any `scmIpRestriction` rule.
  required final pulumi.Input<String> scmIpRestrictionDefaultAction,

  /// A `scmIpRestriction` block as defined above.
  required final pulumi.Input<List<GetWindowsWebAppSiteConfigScmIpRestriction>>
  scmIpRestrictions,

  /// The Minimum version of TLS for requests to SCM.
  required final pulumi.Input<String> scmMinimumTlsVersion,

  /// The Source Control Management Type in use.
  required final pulumi.Input<String> scmType,

  /// Is the Windows Web App `ipRestriction` configuration used for the SCM also.
  required final pulumi.Input<bool> scmUseMainIpRestriction,

  /// Does the Windows Web App use a 32-bit worker.
  required final pulumi.Input<bool> use32BitWorker,

  /// A `virtualApplication` block as defined below.
  required final pulumi.Input<
    List<GetWindowsWebAppSiteConfigVirtualApplication>
  >
  virtualApplications,

  /// Are all outbound traffic to NAT Gateways, Network Security Groups and User Defined Routes applied?
  required final pulumi.Input<bool> vnetRouteAllEnabled,

  /// Are Web Sockets enabled?
  required final pulumi.Input<bool> websocketsEnabled,

  /// The string representation of the Windows FX Version.
  required final pulumi.Input<String> windowsFxVersion,

  /// The number of Workers for this Windows App Service.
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
            List<GetWindowsWebAppSiteConfigApplicationStack>,
            List<Map<String, dynamic>>
          >(
            applicationStacks,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppSiteConfigApplicationStack,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoHealSettings':
          pulumi.Input.mapInputValue<
            List<GetWindowsWebAppSiteConfigAutoHealSetting>,
            List<Map<String, dynamic>>
          >(
            autoHealSettings,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppSiteConfigAutoHealSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'containerRegistryManagedIdentityClientId':
          containerRegistryManagedIdentityClientId,
      'containerRegistryUseManagedIdentity':
          containerRegistryUseManagedIdentity,
      'cors':
          pulumi.Input.mapInputValue<
            List<GetWindowsWebAppSiteConfigCor>,
            List<Map<String, dynamic>>
          >(
            cors,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppSiteConfigCor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultDocuments': defaultDocuments,
      'detailedErrorLoggingEnabled': detailedErrorLoggingEnabled,
      'ftpsState': ftpsState,
      'handlerMappings':
          pulumi.Input.mapInputValue<
            List<GetWindowsWebAppSiteConfigHandlerMapping>,
            List<Map<String, dynamic>>
          >(
            handlerMappings,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppSiteConfigHandlerMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'healthCheckEvictionTimeInMin': healthCheckEvictionTimeInMin,
      'healthCheckPath': healthCheckPath,
      'http2Enabled': http2Enabled,
      'ipRestrictionDefaultAction': ipRestrictionDefaultAction,
      'ipRestrictions':
          pulumi.Input.mapInputValue<
            List<GetWindowsWebAppSiteConfigIpRestriction>,
            List<Map<String, dynamic>>
          >(
            ipRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppSiteConfigIpRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
            List<GetWindowsWebAppSiteConfigScmIpRestriction>,
            List<Map<String, dynamic>>
          >(
            scmIpRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppSiteConfigScmIpRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scmMinimumTlsVersion': scmMinimumTlsVersion,
      'scmType': scmType,
      'scmUseMainIpRestriction': scmUseMainIpRestriction,
      'use32BitWorker': use32BitWorker,
      'virtualApplications':
          pulumi.Input.mapInputValue<
            List<GetWindowsWebAppSiteConfigVirtualApplication>,
            List<Map<String, dynamic>>
          >(
            virtualApplications,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppSiteConfigVirtualApplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      applicationStacks: pulumi.decodeInput(
        map['applicationStacks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppSiteConfigApplicationStack.fromMap,
        ),
      ),
      autoHealSettings: pulumi.decodeInput(
        map['autoHealSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppSiteConfigAutoHealSetting.fromMap,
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
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppSiteConfigCor.fromMap,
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
      ftpsState: pulumi.decodeInput(map['ftpsState'], pulumi.decodeString),
      handlerMappings: pulumi.decodeInput(
        map['handlerMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppSiteConfigHandlerMapping.fromMap,
        ),
      ),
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
          GetWindowsWebAppSiteConfigIpRestriction.fromMap,
        ),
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
          GetWindowsWebAppSiteConfigScmIpRestriction.fromMap,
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
      virtualApplications: pulumi.decodeInput(
        map['virtualApplications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppSiteConfigVirtualApplication.fromMap,
        ),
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
