// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_standard_site_config_cors.dart';
import 'get_standard_site_config_ip_restriction.dart';
import 'get_standard_site_config_scm_ip_restriction.dart';

class const GetStandardSiteConfig({
  /// Should the Logic App be loaded at all times?
  required final pulumi.Input<bool> alwaysOn,

  /// The number of workers this Logic App can scale out to. Only applicable to apps on the Consumption and Premium plan.
  required final pulumi.Input<int> appScaleLimit,

  /// The Auto-swap slot name.
  required final pulumi.Input<String> autoSwapSlotName,

  /// A `cors` block as defined below.
  required final pulumi.Input<GetStandardSiteConfigCors> cors,

  /// The version of the .NET framework's CLR used in this Logic App.
  required final pulumi.Input<String> dotnetFrameworkVersion,

  /// The number of minimum instances for this Logic App Only affects apps on the Premium plan.
  required final pulumi.Input<int> elasticInstanceMinimum,

  /// The state of FTP / FTPS service for this Logic App.
  required final pulumi.Input<String> ftpsState,

  /// Path which will be checked for this Logic App health.
  required final pulumi.Input<String> healthCheckPath,

  /// Specifies whether the HTTP2 protocol should be enabled.
  required final pulumi.Input<bool> http2Enabled,

  /// The default action taken when no `ipRestriction` rules match.
  required final pulumi.Input<String> ipRestrictionDefaultAction,

  /// A list of `ipRestriction` objects representing IP restrictions as defined below.
  required final pulumi.Input<List<GetStandardSiteConfigIpRestriction>>
  ipRestrictions,

  /// Linux App Framework and version for the Logic App.
  required final pulumi.Input<String> linuxFxVersion,

  /// The minimum supported TLS version for the Logic App.
  required final pulumi.Input<String> minTlsVersion,

  /// The number of pre-warmed instances for this Logic App Only affects apps on the Premium plan.
  required final pulumi.Input<int> preWarmedInstanceCount,
  required final pulumi.Input<bool> publicNetworkAccessEnabled,

  /// Should Runtime Scale Monitoring be enabled?. Only applicable to apps on the Premium plan.
  required final pulumi.Input<bool> runtimeScaleMonitoringEnabled,

  /// The default action taken when no `scmIpRestriction` rules match.
  required final pulumi.Input<String> scmIpRestrictionDefaultAction,

  /// A list of `scmIpRestriction` objects representing SCM IP restrictions as defined below.
  required final pulumi.Input<List<GetStandardSiteConfigScmIpRestriction>>
  scmIpRestrictions,

  /// The minimum version of TLS required for SSL requests to the SCM site.
  required final pulumi.Input<String> scmMinTlsVersion,

  /// The type of Source Control used by the Logic App in use by the Windows Function App.
  required final pulumi.Input<String> scmType,

  /// Should the Logic App `ipRestriction` configuration be used for the SCM too.
  required final pulumi.Input<bool> scmUseMainIpRestriction,

  /// Should the Logic App run in 32 bit mode, rather than 64 bit mode?
  required final pulumi.Input<bool> use32BitWorkerProcess,

  /// Should all outbound traffic to have Virtual Network Security Groups and User Defined Routes applied.
  required final pulumi.Input<bool> vnetRouteAllEnabled,

  /// Should WebSockets be enabled?
  required final pulumi.Input<bool> websocketsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysOn': alwaysOn,
      'appScaleLimit': appScaleLimit,
      'autoSwapSlotName': autoSwapSlotName,
      'cors':
          pulumi.Input.mapInputValue<
            GetStandardSiteConfigCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'dotnetFrameworkVersion': dotnetFrameworkVersion,
      'elasticInstanceMinimum': elasticInstanceMinimum,
      'ftpsState': ftpsState,
      'healthCheckPath': healthCheckPath,
      'http2Enabled': http2Enabled,
      'ipRestrictionDefaultAction': ipRestrictionDefaultAction,
      'ipRestrictions':
          pulumi.Input.mapInputValue<
            List<GetStandardSiteConfigIpRestriction>,
            List<Map<String, dynamic>>
          >(
            ipRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  GetStandardSiteConfigIpRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'linuxFxVersion': linuxFxVersion,
      'minTlsVersion': minTlsVersion,
      'preWarmedInstanceCount': preWarmedInstanceCount,
      'publicNetworkAccessEnabled': publicNetworkAccessEnabled,
      'runtimeScaleMonitoringEnabled': runtimeScaleMonitoringEnabled,
      'scmIpRestrictionDefaultAction': scmIpRestrictionDefaultAction,
      'scmIpRestrictions':
          pulumi.Input.mapInputValue<
            List<GetStandardSiteConfigScmIpRestriction>,
            List<Map<String, dynamic>>
          >(
            scmIpRestrictions,
            (value) =>
                pulumi.Input.encodeList<
                  GetStandardSiteConfigScmIpRestriction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scmMinTlsVersion': scmMinTlsVersion,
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
        GetStandardSiteConfigCors.fromMap,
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
      ipRestrictionDefaultAction: pulumi.decodeInput(
        map['ipRestrictionDefaultAction'],
        pulumi.decodeString,
      ),
      ipRestrictions: pulumi.decodeInput(
        map['ipRestrictions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetStandardSiteConfigIpRestriction.fromMap,
        ),
      ),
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
      publicNetworkAccessEnabled: pulumi.decodeInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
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
          GetStandardSiteConfigScmIpRestriction.fromMap,
        ),
      ),
      scmMinTlsVersion: pulumi.decodeInput(
        map['scmMinTlsVersion'],
        pulumi.decodeString,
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
