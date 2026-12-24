// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_v3_cluster_setting.dart';

/// {@template pulumi_appservice_environment_v3_environment_v3_args_doc}
/// The set of arguments for EnvironmentV3.
/// {@endtemplate}
/// {@macro pulumi_appservice_environment_v3_environment_v3_args_doc}
class const EnvironmentV3Args({
  /// Should new Private Endpoint Connections be allowed. Defaults to `true`.
  final pulumi.Input<bool?>? allowNewPrivateEndpointConnections,

  /// Zero or more `clusterSetting` blocks as defined below.
  final pulumi.Input<List<EnvironmentV3ClusterSetting>?>? clusterSettings,

  /// This ASEv3 should use dedicated Hosts. Possible values are `2`. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? dedicatedHostCount,

  /// Specifies which endpoints to serve internally in the Virtual Network for the App Service Environment. Possible values are `None` (for an External VIP Type), and `"Web, Publishing"` (for an Internal VIP Type). Defaults to `None`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? internalLoadBalancingMode,

  /// The name of the App Service Environment. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Whether to enable remote debug. Defaults to `false`.
  final pulumi.Input<bool?>? remoteDebuggingEnabled,

  /// The name of the Resource Group where the App Service Environment exists. Defaults to the Resource Group of the Subnet (specified by `subnetId`). Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the Subnet which the App Service Environment should be connected to. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** a /24 or larger CIDR is required. Once associated with an ASE, this size cannot be changed.
  ///
  /// &gt; **Note:** This Subnet requires a delegation to `Microsoft.Web/hostingEnvironments` as detailed in the example above.
  required final pulumi.Input<String> subnetId,

  /// A mapping of tags to assign to the resource.
  ///
  /// &gt; **Note:** The underlying API does not currently support changing Tags on this resource. Making changes in the portal for tags will cause Terraform to detect a change that will force a recreation of the ASEV3 unless `ignoreChanges` lifecycle meta-argument is used.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Set to `true` to deploy the ASEv3 with availability zones supported. Zonal ASEs can be deployed in some regions, you can refer to [Availability Zone support for App Service Environments](https://docs.microsoft.com/azure/app-service/environment/zone-redundancy). You can only set either `dedicatedHostCount` or `zoneRedundant` but not both. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Setting this value will provision 2 Physical Hosts for your App Service Environment V3, this is done at additional cost, please be aware of the pricing commitment in the [General Availability Notes](https://techcommunity.microsoft.com/t5/apps-on-azure/announcing-app-service-environment-v3-ga/ba-p/2517990)
  final pulumi.Input<bool?>? zoneRedundant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowNewPrivateEndpointConnections': ?allowNewPrivateEndpointConnections,
      'clusterSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentV3ClusterSetting>,
            List<Map<String, dynamic>>
          >(
            clusterSettings,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentV3ClusterSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dedicatedHostCount': ?dedicatedHostCount,
      'internalLoadBalancingMode': ?internalLoadBalancingMode,
      'name': ?name,
      'remoteDebuggingEnabled': ?remoteDebuggingEnabled,
      'resourceGroupName': resourceGroupName,
      'subnetId': subnetId,
      'tags': ?tags,
      'zoneRedundant': ?zoneRedundant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowNewPrivateEndpointConnections: pulumi.decodeOptionalInput(
        map['allowNewPrivateEndpointConnections'],
        pulumi.decodeBool,
      ),
      clusterSettings: pulumi.decodeOptionalInput(
        map['clusterSettings'],
        (value) =>
            pulumi.decodeObjectList(value, EnvironmentV3ClusterSetting.fromMap),
      ),
      dedicatedHostCount: pulumi.decodeOptionalInput(
        map['dedicatedHostCount'],
        pulumi.decodeInt,
      ),
      internalLoadBalancingMode: pulumi.decodeOptionalInput(
        map['internalLoadBalancingMode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      remoteDebuggingEnabled: pulumi.decodeOptionalInput(
        map['remoteDebuggingEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zoneRedundant: pulumi.decodeOptionalInput(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
