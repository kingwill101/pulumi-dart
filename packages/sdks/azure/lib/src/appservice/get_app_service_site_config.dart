// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_service_site_config_cor.dart';
import 'get_app_service_site_config_ip_restriction.dart';
import 'get_app_service_site_config_scm_ip_restriction.dart';

class const GetAppServiceSiteConfig({
  /// Are Managed Identity Credentials used for Azure Container Registry pull.
  required final pulumi.Input<bool> acrUseManagedIdentityCredentials,

  /// The User Managed Identity Client Id.
  required final pulumi.Input<String> acrUserManagedIdentityClientId,

  /// Is the app loaded at all times?
  required final pulumi.Input<bool> alwaysOn,

  /// App command line to launch.
  required final pulumi.Input<String> appCommandLine,

  /// A `cors` block as defined above.
  required final pulumi.Input<List<GetAppServiceSiteConfigCor>> cors,

  /// The ordering of default documents to load, if an address isn't specified.
  required final pulumi.Input<List<String>> defaultDocuments,

  /// The version of the .NET framework's CLR used in this App Service.
  required final pulumi.Input<String> dotnetFrameworkVersion,

  /// State of FTP / FTPS service for this AppService.
  required final pulumi.Input<String> ftpsState,

  /// The health check path to be pinged by App Service.
  required final pulumi.Input<String> healthCheckPath,

  /// Is HTTP2 Enabled on this App Service?
  required final pulumi.Input<bool> http2Enabled,

  /// One or more `ipRestriction` blocks as defined above.
  required final pulumi.Input<List<GetAppServiceSiteConfigIpRestriction>>
  ipRestrictions,

  /// The Java Container in use.
  required final pulumi.Input<String> javaContainer,

  /// The version of the Java Container in use.
  required final pulumi.Input<String> javaContainerVersion,

  /// The version of Java in use.
  required final pulumi.Input<String> javaVersion,

  /// Linux App Framework and version for the AppService.
  required final pulumi.Input<String> linuxFxVersion,

  /// Is "MySQL In App" Enabled? This runs a local MySQL instance with your app and shares resources from the App Service plan.
  required final pulumi.Input<bool> localMysqlEnabled,

  /// The Managed Pipeline Mode used in this App Service.
  required final pulumi.Input<String> managedPipelineMode,

  /// The minimum supported TLS version for this App Service.
  required final pulumi.Input<String> minTlsVersion,

  /// The scaled number of workers (for per site scaling) of this App Service.
  required final pulumi.Input<int> numberOfWorkers,

  /// The version of PHP used in this App Service.
  required final pulumi.Input<String> phpVersion,

  /// The version of Python used in this App Service.
  required final pulumi.Input<String> pythonVersion,

  /// Is Remote Debugging Enabled in this App Service?
  required final pulumi.Input<bool> remoteDebuggingEnabled,

  /// Which version of Visual Studio is the Remote Debugger compatible with?
  required final pulumi.Input<String> remoteDebuggingVersion,

  /// One or more `scmIpRestriction` blocks as defined above.
  required final pulumi.Input<List<GetAppServiceSiteConfigScmIpRestriction>>
  scmIpRestrictions,

  /// The type of Source Control enabled for this App Service.
  required final pulumi.Input<String> scmType,

  /// IP security restrictions for scm to use main.
  required final pulumi.Input<bool> scmUseMainIpRestriction,

  /// Does the App Service run in 32 bit mode, rather than 64 bit mode?
  required final pulumi.Input<bool> use32BitWorkerProcess,

  /// (Optional) Should all outbound traffic to have Virtual Network Security Groups and User Defined Routes applied?
  required final pulumi.Input<bool> vnetRouteAllEnabled,

  /// Are WebSockets enabled for this App Service?
  required final pulumi.Input<bool> websocketsEnabled,

  /// Windows Container Docker Image for the AppService.
  required final pulumi.Input<String> windowsFxVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acrUseManagedIdentityCredentials': acrUseManagedIdentityCredentials,
      'acrUserManagedIdentityClientId': acrUserManagedIdentityClientId,
      'alwaysOn': alwaysOn,
      'appCommandLine': appCommandLine,
      'cors':
          pulumi.Input.mapInputValue<
            List<GetAppServiceSiteConfigCor>,
            List<Map<String, dynamic>>
          >(
            cors,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppServiceSiteConfigCor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultDocuments': defaultDocuments,
      'dotnetFrameworkVersion': dotnetFrameworkVersion,
      'ftpsState': ftpsState,
      'healthCheckPath': healthCheckPath,
      'http2Enabled': http2Enabled,
      'ipRestrictions':
          pulumi.Input.mapInputValue<
            List<GetAppServiceSiteConfigIpRestriction>,
            List<Map<String, dynamic>>
          >(
            ipRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppServiceSiteConfigIpRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'javaContainer': javaContainer,
      'javaContainerVersion': javaContainerVersion,
      'javaVersion': javaVersion,
      'linuxFxVersion': linuxFxVersion,
      'localMysqlEnabled': localMysqlEnabled,
      'managedPipelineMode': managedPipelineMode,
      'minTlsVersion': minTlsVersion,
      'numberOfWorkers': numberOfWorkers,
      'phpVersion': phpVersion,
      'pythonVersion': pythonVersion,
      'remoteDebuggingEnabled': remoteDebuggingEnabled,
      'remoteDebuggingVersion': remoteDebuggingVersion,
      'scmIpRestrictions':
          pulumi.Input.mapInputValue<
            List<GetAppServiceSiteConfigScmIpRestriction>,
            List<Map<String, dynamic>>
          >(
            scmIpRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppServiceSiteConfigScmIpRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scmType': scmType,
      'scmUseMainIpRestriction': scmUseMainIpRestriction,
      'use32BitWorkerProcess': use32BitWorkerProcess,
      'vnetRouteAllEnabled': vnetRouteAllEnabled,
      'websocketsEnabled': websocketsEnabled,
      'windowsFxVersion': windowsFxVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acrUseManagedIdentityCredentials: pulumi.decodeInput(
        map['acrUseManagedIdentityCredentials'],
        pulumi.decodeBool,
      ),
      acrUserManagedIdentityClientId: pulumi.decodeInput(
        map['acrUserManagedIdentityClientId'],
        pulumi.decodeString,
      ),
      alwaysOn: pulumi.decodeInput(map['alwaysOn'], pulumi.decodeBool),
      appCommandLine: pulumi.decodeInput(
        map['appCommandLine'],
        pulumi.decodeString,
      ),
      cors: pulumi.decodeInput(
        map['cors'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppServiceSiteConfigCor.fromMap),
      ),
      defaultDocuments: pulumi.decodeInput(
        map['defaultDocuments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dotnetFrameworkVersion: pulumi.decodeInput(
        map['dotnetFrameworkVersion'],
        pulumi.decodeString,
      ),
      ftpsState: pulumi.decodeInput(map['ftpsState'], pulumi.decodeString),
      healthCheckPath: pulumi.decodeInput(
        map['healthCheckPath'],
        pulumi.decodeString,
      ),
      http2Enabled: pulumi.decodeInput(map['http2Enabled'], pulumi.decodeBool),
      ipRestrictions: pulumi.decodeInput(
        map['ipRestrictions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppServiceSiteConfigIpRestriction.fromMap,
        ),
      ),
      javaContainer: pulumi.decodeInput(
        map['javaContainer'],
        pulumi.decodeString,
      ),
      javaContainerVersion: pulumi.decodeInput(
        map['javaContainerVersion'],
        pulumi.decodeString,
      ),
      javaVersion: pulumi.decodeInput(map['javaVersion'], pulumi.decodeString),
      linuxFxVersion: pulumi.decodeInput(
        map['linuxFxVersion'],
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
      minTlsVersion: pulumi.decodeInput(
        map['minTlsVersion'],
        pulumi.decodeString,
      ),
      numberOfWorkers: pulumi.decodeInput(
        map['numberOfWorkers'],
        pulumi.decodeInt,
      ),
      phpVersion: pulumi.decodeInput(map['phpVersion'], pulumi.decodeString),
      pythonVersion: pulumi.decodeInput(
        map['pythonVersion'],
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
      scmIpRestrictions: pulumi.decodeInput(
        map['scmIpRestrictions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppServiceSiteConfigScmIpRestriction.fromMap,
        ),
      ),
      scmType: pulumi.decodeInput(map['scmType'], pulumi.decodeString),
      scmUseMainIpRestriction: pulumi.decodeInput(
        map['scmUseMainIpRestriction'],
        pulumi.decodeBool,
      ),
      use32BitWorkerProcess: pulumi.decodeInput(
        map['use32BitWorkerProcess'],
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
    );
  }
}
