// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkspaceCustomParameters({
  /// The ID of a Azure Machine Learning workspace to link with Databricks workspace. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? machineLearningWorkspaceId,

  /// Name of the NAT gateway for Secure Cluster Connectivity (No Public IP) workspace subnets (only for workspace with managed virtual network). Defaults to `nat-gateway`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? natGatewayName,

  /// Are public IP Addresses not allowed? Possible values are `true` or `false`. Defaults to `true`.
  ///
  /// &gt; **Note:** Updating `noPublicIp` parameter is only allowed if the value is changing from `false` to `true` and only for VNet-injected workspaces.
  ///
  /// &gt; **Note:** In `v3.104.0` and higher of the provider the `noPublicIp` parameter will now default to `true` instead of `false`.
  final pulumi.Input<bool?>? noPublicIp,

  /// The name of the Private Subnet within the Virtual Network. Required if `virtualNetworkId` is set. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? privateSubnetName,

  /// The resource ID of the `azure.network.SubnetNetworkSecurityGroupAssociation` resource which is referred to by the `privateSubnetName` field. This is the same as the ID of the subnet referred to by the `privateSubnetName` field. Required if `virtualNetworkId` is set.
  final pulumi.Input<String?>? privateSubnetNetworkSecurityGroupAssociationId,

  /// Name of the Public IP for No Public IP workspace with managed virtual network. Defaults to `nat-gw-public-ip`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? publicIpName,

  /// The name of the Public Subnet within the Virtual Network. Required if `virtualNetworkId` is set. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? publicSubnetName,

  /// The resource ID of the `azure.network.SubnetNetworkSecurityGroupAssociation` resource which is referred to by the `publicSubnetName` field. This is the same as the ID of the subnet referred to by the `publicSubnetName` field. Required if `virtualNetworkId` is set.
  final pulumi.Input<String?>? publicSubnetNetworkSecurityGroupAssociationId,

  /// Default Databricks File Storage account name. Defaults to a randomized name(e.g. `dbstoragel6mfeghoe5kxu`). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageAccountName,

  /// Storage account SKU name. Possible values include `Standard_LRS`, `Standard_GRS`, `Standard_RAGRS`, `Standard_GZRS`, `Standard_RAGZRS`, `Standard_ZRS`, `Premium_LRS` or `Premium_ZRS`. Defaults to `Standard_GRS`.
  final pulumi.Input<String?>? storageAccountSkuName,

  /// The ID of a Virtual Network where this Databricks Cluster should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? virtualNetworkId,

  /// Address prefix for Managed virtual network. Defaults to `10.139`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Databricks requires that a network security group is associated with the `public` and `private` subnets when a `virtualNetworkId` has been defined. Both `public` and `private` subnets must be delegated to `Microsoft.Databricks/workspaces`. For more information about subnet delegation see the [product documentation](https://docs.microsoft.com/azure/virtual-network/subnet-delegation-overview).
  final pulumi.Input<String?>? vnetAddressPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'machineLearningWorkspaceId': ?machineLearningWorkspaceId,
      'natGatewayName': ?natGatewayName,
      'noPublicIp': ?noPublicIp,
      'privateSubnetName': ?privateSubnetName,
      'privateSubnetNetworkSecurityGroupAssociationId':
          ?privateSubnetNetworkSecurityGroupAssociationId,
      'publicIpName': ?publicIpName,
      'publicSubnetName': ?publicSubnetName,
      'publicSubnetNetworkSecurityGroupAssociationId':
          ?publicSubnetNetworkSecurityGroupAssociationId,
      'storageAccountName': ?storageAccountName,
      'storageAccountSkuName': ?storageAccountSkuName,
      'virtualNetworkId': ?virtualNetworkId,
      'vnetAddressPrefix': ?vnetAddressPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      machineLearningWorkspaceId: pulumi.decodeOptionalInput(
        map['machineLearningWorkspaceId'],
        pulumi.decodeString,
      ),
      natGatewayName: pulumi.decodeOptionalInput(
        map['natGatewayName'],
        pulumi.decodeString,
      ),
      noPublicIp: pulumi.decodeOptionalInput(
        map['noPublicIp'],
        pulumi.decodeBool,
      ),
      privateSubnetName: pulumi.decodeOptionalInput(
        map['privateSubnetName'],
        pulumi.decodeString,
      ),
      privateSubnetNetworkSecurityGroupAssociationId: pulumi
          .decodeOptionalInput(
            map['privateSubnetNetworkSecurityGroupAssociationId'],
            pulumi.decodeString,
          ),
      publicIpName: pulumi.decodeOptionalInput(
        map['publicIpName'],
        pulumi.decodeString,
      ),
      publicSubnetName: pulumi.decodeOptionalInput(
        map['publicSubnetName'],
        pulumi.decodeString,
      ),
      publicSubnetNetworkSecurityGroupAssociationId: pulumi.decodeOptionalInput(
        map['publicSubnetNetworkSecurityGroupAssociationId'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      storageAccountSkuName: pulumi.decodeOptionalInput(
        map['storageAccountSkuName'],
        pulumi.decodeString,
      ),
      virtualNetworkId: pulumi.decodeOptionalInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
      vnetAddressPrefix: pulumi.decodeOptionalInput(
        map['vnetAddressPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
