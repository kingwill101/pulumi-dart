// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workspace_custom_boolean_parameter.dart';
import 'workspace_custom_string_parameter.dart';
import 'workspace_encryption_parameter.dart';
import 'workspace_no_public_ipboolean_parameter.dart';

/// Custom Parameters used for Workspace Creation. Not allowed in Serverless ComputeMode workspace.
class const WorkspaceCustomParameters({
  /// The ID of a Azure Machine Learning workspace to link with Databricks workspace. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameter?>? amlWorkspaceId,

  /// The name of the Private Subnet within the Virtual Network. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameter?>? customPrivateSubnetName,

  /// The name of a Public Subnet within the Virtual Network. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameter?>? customPublicSubnetName,

  /// The ID of a Virtual Network where this Databricks Cluster should be created. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameter?>? customVirtualNetworkId,

  /// Boolean indicating whether the public IP should be disabled. Default value is true. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceNoPublicIPBooleanParameter?>? enableNoPublicIp,

  /// Contains the encryption details for Customer-Managed Key (CMK) enabled workspace.Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceEncryptionParameter?>? encryption,

  /// Name of the outbound Load Balancer Backend Pool for Secure Cluster Connectivity (No Public IP). Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameter?>?
  loadBalancerBackendPoolName,

  /// Resource URI of Outbound Load balancer for Secure Cluster Connectivity (No Public IP) workspace. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameter?>? loadBalancerId,

  /// Name of the NAT gateway for Secure Cluster Connectivity (No Public IP) workspace subnets. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameter?>? natGatewayName,

  /// Prepare the workspace for encryption. Enables the Managed Identity for managed storage account. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomBooleanParameter?>? prepareEncryption,

  /// Name of the Public IP for No Public IP workspace with managed vNet. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameter?>? publicIpName,

  /// A boolean indicating whether or not the DBFS root file system will be enabled with secondary layer of encryption with platform managed keys for data at rest. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomBooleanParameter?>?
  requireInfrastructureEncryption,

  /// Default DBFS storage account name. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameter?>? storageAccountName,

  /// Storage account SKU name, ex: Standard_GRS, Standard_LRS. Refer https://aka.ms/storageskus for valid inputs. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameter?>? storageAccountSkuName,

  /// Address prefix for Managed virtual network. Default value for this input is 10.139. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameter?>? vnetAddressPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amlWorkspaceId':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameter,
            Map<String, dynamic>
          >(amlWorkspaceId, (value) => value.toMap()),
      'customPrivateSubnetName':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameter,
            Map<String, dynamic>
          >(customPrivateSubnetName, (value) => value.toMap()),
      'customPublicSubnetName':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameter,
            Map<String, dynamic>
          >(customPublicSubnetName, (value) => value.toMap()),
      'customVirtualNetworkId':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameter,
            Map<String, dynamic>
          >(customVirtualNetworkId, (value) => value.toMap()),
      'enableNoPublicIp':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceNoPublicIPBooleanParameter,
            Map<String, dynamic>
          >(enableNoPublicIp, (value) => value.toMap()),
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceEncryptionParameter,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'loadBalancerBackendPoolName':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameter,
            Map<String, dynamic>
          >(loadBalancerBackendPoolName, (value) => value.toMap()),
      'loadBalancerId':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameter,
            Map<String, dynamic>
          >(loadBalancerId, (value) => value.toMap()),
      'natGatewayName':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameter,
            Map<String, dynamic>
          >(natGatewayName, (value) => value.toMap()),
      'prepareEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomBooleanParameter,
            Map<String, dynamic>
          >(prepareEncryption, (value) => value.toMap()),
      'publicIpName':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameter,
            Map<String, dynamic>
          >(publicIpName, (value) => value.toMap()),
      'requireInfrastructureEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomBooleanParameter,
            Map<String, dynamic>
          >(requireInfrastructureEncryption, (value) => value.toMap()),
      'storageAccountName':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameter,
            Map<String, dynamic>
          >(storageAccountName, (value) => value.toMap()),
      'storageAccountSkuName':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameter,
            Map<String, dynamic>
          >(storageAccountSkuName, (value) => value.toMap()),
      'vnetAddressPrefix':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameter,
            Map<String, dynamic>
          >(vnetAddressPrefix, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amlWorkspaceId: pulumi.decodeOptionalObjectInput(
        map['amlWorkspaceId'],
        WorkspaceCustomStringParameter.fromMap,
      ),
      customPrivateSubnetName: pulumi.decodeOptionalObjectInput(
        map['customPrivateSubnetName'],
        WorkspaceCustomStringParameter.fromMap,
      ),
      customPublicSubnetName: pulumi.decodeOptionalObjectInput(
        map['customPublicSubnetName'],
        WorkspaceCustomStringParameter.fromMap,
      ),
      customVirtualNetworkId: pulumi.decodeOptionalObjectInput(
        map['customVirtualNetworkId'],
        WorkspaceCustomStringParameter.fromMap,
      ),
      enableNoPublicIp: pulumi.decodeOptionalObjectInput(
        map['enableNoPublicIp'],
        WorkspaceNoPublicIPBooleanParameter.fromMap,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        WorkspaceEncryptionParameter.fromMap,
      ),
      loadBalancerBackendPoolName: pulumi.decodeOptionalObjectInput(
        map['loadBalancerBackendPoolName'],
        WorkspaceCustomStringParameter.fromMap,
      ),
      loadBalancerId: pulumi.decodeOptionalObjectInput(
        map['loadBalancerId'],
        WorkspaceCustomStringParameter.fromMap,
      ),
      natGatewayName: pulumi.decodeOptionalObjectInput(
        map['natGatewayName'],
        WorkspaceCustomStringParameter.fromMap,
      ),
      prepareEncryption: pulumi.decodeOptionalObjectInput(
        map['prepareEncryption'],
        WorkspaceCustomBooleanParameter.fromMap,
      ),
      publicIpName: pulumi.decodeOptionalObjectInput(
        map['publicIpName'],
        WorkspaceCustomStringParameter.fromMap,
      ),
      requireInfrastructureEncryption: pulumi.decodeOptionalObjectInput(
        map['requireInfrastructureEncryption'],
        WorkspaceCustomBooleanParameter.fromMap,
      ),
      storageAccountName: pulumi.decodeOptionalObjectInput(
        map['storageAccountName'],
        WorkspaceCustomStringParameter.fromMap,
      ),
      storageAccountSkuName: pulumi.decodeOptionalObjectInput(
        map['storageAccountSkuName'],
        WorkspaceCustomStringParameter.fromMap,
      ),
      vnetAddressPrefix: pulumi.decodeOptionalObjectInput(
        map['vnetAddressPrefix'],
        WorkspaceCustomStringParameter.fromMap,
      ),
    );
  }
}
