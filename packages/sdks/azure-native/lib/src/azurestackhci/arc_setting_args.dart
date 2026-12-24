// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arc_connectivity_properties.dart';

/// {@template pulumi_azurestackhci_arc_setting_args_doc}
/// The set of arguments for ArcSetting.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_arc_setting_args_doc}
class const ArcSettingArgs({
  /// App id of arc AAD identity.
  final pulumi.Input<String?>? arcApplicationClientId,

  /// Object id of arc AAD identity.
  final pulumi.Input<String?>? arcApplicationObjectId,

  /// Tenant id of arc AAD identity.
  final pulumi.Input<String?>? arcApplicationTenantId,

  /// The resource group that hosts the Arc agents, ie. Hybrid Compute Machine resources.
  final pulumi.Input<String?>? arcInstanceResourceGroup,

  /// Object id of arc AAD service principal.
  final pulumi.Input<String?>? arcServicePrincipalObjectId,

  /// The name of the proxy resource holding details of HCI ArcSetting information.
  final pulumi.Input<String?>? arcSettingName,

  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// contains connectivity related configuration for ARC resources
  final pulumi.Input<List<ArcConnectivityProperties>?>? connectivityProperties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcApplicationClientId': ?arcApplicationClientId,
      'arcApplicationObjectId': ?arcApplicationObjectId,
      'arcApplicationTenantId': ?arcApplicationTenantId,
      'arcInstanceResourceGroup': ?arcInstanceResourceGroup,
      'arcServicePrincipalObjectId': ?arcServicePrincipalObjectId,
      'arcSettingName': ?arcSettingName,
      'clusterName': clusterName,
      'connectivityProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<ArcConnectivityProperties>,
            List<Map<String, dynamic>>
          >(
            connectivityProperties,
            (value) =>
                pulumi.Input.encodeList<
                  ArcConnectivityProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcApplicationClientId: pulumi.decodeOptionalInput(
        map['arcApplicationClientId'],
        pulumi.decodeString,
      ),
      arcApplicationObjectId: pulumi.decodeOptionalInput(
        map['arcApplicationObjectId'],
        pulumi.decodeString,
      ),
      arcApplicationTenantId: pulumi.decodeOptionalInput(
        map['arcApplicationTenantId'],
        pulumi.decodeString,
      ),
      arcInstanceResourceGroup: pulumi.decodeOptionalInput(
        map['arcInstanceResourceGroup'],
        pulumi.decodeString,
      ),
      arcServicePrincipalObjectId: pulumi.decodeOptionalInput(
        map['arcServicePrincipalObjectId'],
        pulumi.decodeString,
      ),
      arcSettingName: pulumi.decodeOptionalInput(
        map['arcSettingName'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      connectivityProperties: pulumi.decodeOptionalInput(
        map['connectivityProperties'],
        (value) =>
            pulumi.decodeObjectList(value, ArcConnectivityProperties.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
