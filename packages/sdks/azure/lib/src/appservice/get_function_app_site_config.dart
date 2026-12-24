// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_function_app_site_config_cors.dart';
import 'get_function_app_site_config_ip_restriction.dart';
import 'get_function_app_site_config_scm_ip_restriction.dart';

class const GetFunctionAppSiteConfig({
  /// Is the app loaded at all times?
  required final pulumi.Input<bool> alwaysOn,

  /// The number of workers this function app can scale out to. Only applicable to apps on the Consumption and Premium plan.
  required final pulumi.Input<int> appScaleLimit,
  required final pulumi.Input<String> autoSwapSlotName,

  /// A `cors` block as defined above.
  required final pulumi.Input<GetFunctionAppSiteConfigCors> cors,

  /// The version of the .NET framework's CLR used in this App Service.
  required final pulumi.Input<String> dotnetFrameworkVersion,

  /// The number of minimum instances for this function app. Only applicable to apps on the Premium plan.
  required final pulumi.Input<int> elasticInstanceMinimum,

  /// State of FTP / FTPS service for this AppService.
  required final pulumi.Input<String> ftpsState,
  required final pulumi.Input<String> healthCheckPath,

  /// Is HTTP2 Enabled on this App Service?
  required final pulumi.Input<bool> http2Enabled,

  /// One or more `ipRestriction` blocks as defined above.
  required final pulumi.Input<List<GetFunctionAppSiteConfigIpRestriction>>
  ipRestrictions,

  /// Java version hosted by the function app in Azure.
  required final pulumi.Input<String> javaVersion,

  /// Linux App Framework and version for the AppService.
  required final pulumi.Input<String> linuxFxVersion,

  /// The minimum supported TLS version for this App Service.
  required final pulumi.Input<String> minTlsVersion,

  /// The number of pre-warmed instances for this function app. Only applicable to apps on the Premium plan.
  required final pulumi.Input<int> preWarmedInstanceCount,

  /// Is Runtime Scale Monitoring Enabled on this function app?
  required final pulumi.Input<bool> runtimeScaleMonitoringEnabled,

  /// One or more `scmIpRestriction` blocks as defined above.
  required final pulumi.Input<List<GetFunctionAppSiteConfigScmIpRestriction>>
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
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysOn': alwaysOn,
      'appScaleLimit': appScaleLimit,
      'autoSwapSlotName': autoSwapSlotName,
      'cors':
          pulumi.Input.mapInputValue<
            GetFunctionAppSiteConfigCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'dotnetFrameworkVersion': dotnetFrameworkVersion,
      'elasticInstanceMinimum': elasticInstanceMinimum,
      'ftpsState': ftpsState,
      'healthCheckPath': healthCheckPath,
      'http2Enabled': http2Enabled,
      'ipRestrictions':
          pulumi.Input.mapInputValue<
            List<GetFunctionAppSiteConfigIpRestriction>,
            List<Map<String, dynamic>>
          >(
            ipRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  GetFunctionAppSiteConfigIpRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'javaVersion': javaVersion,
      'linuxFxVersion': linuxFxVersion,
      'minTlsVersion': minTlsVersion,
      'preWarmedInstanceCount': preWarmedInstanceCount,
      'runtimeScaleMonitoringEnabled': runtimeScaleMonitoringEnabled,
      'scmIpRestrictions':
          pulumi.Input.mapInputValue<
            List<GetFunctionAppSiteConfigScmIpRestriction>,
            List<Map<String, dynamic>>
          >(
            scmIpRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  GetFunctionAppSiteConfigScmIpRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scmType': scmType,
      'scmUseMainIpRestriction': scmUseMainIpRestriction,
      'use32BitWorkerProcess': use32BitWorkerProcess,
      'vnetRouteAllEnabled': vnetRouteAllEnabled,
      'websocketsEnabled': websocketsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alwaysOn: pulumi.decodeInput(map['alwaysOn'], pulumi.decodeBool),
      appScaleLimit: pulumi.decodeInput(map['appScaleLimit'], pulumi.decodeInt),
      autoSwapSlotName: pulumi.decodeInput(
        map['autoSwapSlotName'],
        pulumi.decodeString,
      ),
      cors: pulumi.decodeObjectInput(
        map['cors'],
        GetFunctionAppSiteConfigCors.fromMap,
      ),
      dotnetFrameworkVersion: pulumi.decodeInput(
        map['dotnetFrameworkVersion'],
        pulumi.decodeString,
      ),
      elasticInstanceMinimum: pulumi.decodeInput(
        map['elasticInstanceMinimum'],
        pulumi.decodeInt,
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
          GetFunctionAppSiteConfigIpRestriction.fromMap,
        ),
      ),
      javaVersion: pulumi.decodeInput(map['javaVersion'], pulumi.decodeString),
      linuxFxVersion: pulumi.decodeInput(
        map['linuxFxVersion'],
        pulumi.decodeString,
      ),
      minTlsVersion: pulumi.decodeInput(
        map['minTlsVersion'],
        pulumi.decodeString,
      ),
      preWarmedInstanceCount: pulumi.decodeInput(
        map['preWarmedInstanceCount'],
        pulumi.decodeInt,
      ),
      runtimeScaleMonitoringEnabled: pulumi.decodeInput(
        map['runtimeScaleMonitoringEnabled'],
        pulumi.decodeBool,
      ),
      scmIpRestrictions: pulumi.decodeInput(
        map['scmIpRestrictions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionAppSiteConfigScmIpRestriction.fromMap,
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
    );
  }
}
