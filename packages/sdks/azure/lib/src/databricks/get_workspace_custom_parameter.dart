// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkspaceCustomParameter({
  /// The ID of a Azure Machine Learning workspace to link with Databricks workspace.
  required final pulumi.Input<String> machineLearningWorkspaceId,

  /// Name of the NAT gateway for Secure Cluster Connectivity (No Public IP) workspace subnets (only for workspace with managed virtual network).
  required final pulumi.Input<String> natGatewayName,

  /// Are public IP Addresses not allowed?
  required final pulumi.Input<bool> noPublicIp,

  /// The name of the Private Subnet within the Virtual Network.
  required final pulumi.Input<String> privateSubnetName,

  /// Name of the Public IP for No Public IP workspace with managed virtual network.
  required final pulumi.Input<String> publicIpName,

  /// The name of the Public Subnet within the Virtual Network.
  required final pulumi.Input<String> publicSubnetName,

  /// Default Databricks File Storage account name.
  required final pulumi.Input<String> storageAccountName,

  /// Storage account SKU name.
  required final pulumi.Input<String> storageAccountSkuName,

  /// The ID of a Virtual Network where this Databricks Cluster should be created.
  required final pulumi.Input<String> virtualNetworkId,

  /// Address prefix for Managed virtual network.
  required final pulumi.Input<String> vnetAddressPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'machineLearningWorkspaceId': machineLearningWorkspaceId,
      'natGatewayName': natGatewayName,
      'noPublicIp': noPublicIp,
      'privateSubnetName': privateSubnetName,
      'publicIpName': publicIpName,
      'publicSubnetName': publicSubnetName,
      'storageAccountName': storageAccountName,
      'storageAccountSkuName': storageAccountSkuName,
      'virtualNetworkId': virtualNetworkId,
      'vnetAddressPrefix': vnetAddressPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      machineLearningWorkspaceId: pulumi.decodeInput(
        map['machineLearningWorkspaceId'],
        pulumi.decodeString,
      ),
      natGatewayName: pulumi.decodeInput(
        map['natGatewayName'],
        pulumi.decodeString,
      ),
      noPublicIp: pulumi.decodeInput(map['noPublicIp'], pulumi.decodeBool),
      privateSubnetName: pulumi.decodeInput(
        map['privateSubnetName'],
        pulumi.decodeString,
      ),
      publicIpName: pulumi.decodeInput(
        map['publicIpName'],
        pulumi.decodeString,
      ),
      publicSubnetName: pulumi.decodeInput(
        map['publicSubnetName'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      storageAccountSkuName: pulumi.decodeInput(
        map['storageAccountSkuName'],
        pulumi.decodeString,
      ),
      virtualNetworkId: pulumi.decodeInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
      vnetAddressPrefix: pulumi.decodeInput(
        map['vnetAddressPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
