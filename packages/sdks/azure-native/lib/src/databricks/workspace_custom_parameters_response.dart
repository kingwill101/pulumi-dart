// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workspace_custom_boolean_parameter_response.dart';
import 'workspace_custom_object_parameter_response.dart';
import 'workspace_custom_string_parameter_response.dart';
import 'workspace_encryption_parameter_response.dart';
import 'workspace_no_public_ipboolean_parameter_response.dart';

/// Custom Parameters used for Workspace Creation. Not allowed in Serverless ComputeMode workspace.
class const WorkspaceCustomParametersResponse({
  /// The ID of a Azure Machine Learning workspace to link with Databricks workspace. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameterResponse?>? amlWorkspaceId,

  /// The name of the Private Subnet within the Virtual Network. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameterResponse?>?
  customPrivateSubnetName,

  /// The name of a Public Subnet within the Virtual Network. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameterResponse?>?
  customPublicSubnetName,

  /// The ID of a Virtual Network where this Databricks Cluster should be created. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameterResponse?>?
  customVirtualNetworkId,

  /// Boolean indicating whether the public IP should be disabled. Default value is true. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceNoPublicIPBooleanParameterResponse?>?
  enableNoPublicIp,

  /// Contains the encryption details for Customer-Managed Key (CMK) enabled workspace.Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceEncryptionParameterResponse?>? encryption,

  /// Name of the outbound Load Balancer Backend Pool for Secure Cluster Connectivity (No Public IP). Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameterResponse?>?
  loadBalancerBackendPoolName,

  /// Resource URI of Outbound Load balancer for Secure Cluster Connectivity (No Public IP) workspace. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameterResponse?>? loadBalancerId,

  /// Name of the NAT gateway for Secure Cluster Connectivity (No Public IP) workspace subnets. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameterResponse?>? natGatewayName,

  /// Prepare the workspace for encryption. Enables the Managed Identity for managed storage account. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomBooleanParameterResponse?>?
  prepareEncryption,

  /// Name of the Public IP for No Public IP workspace with managed vNet. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameterResponse?>? publicIpName,

  /// A boolean indicating whether or not the DBFS root file system will be enabled with secondary layer of encryption with platform managed keys for data at rest. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomBooleanParameterResponse?>?
  requireInfrastructureEncryption,

  /// Tags applied to resources under Managed resource group. These can be updated by updating tags at workspace level. Not allowed in Serverless ComputeMode workspace.
  required final pulumi.Input<WorkspaceCustomObjectParameterResponse>
  resourceTags,

  /// Default DBFS storage account name. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameterResponse?>?
  storageAccountName,

  /// Storage account SKU name, ex: Standard_GRS, Standard_LRS. Refer https://aka.ms/storageskus for valid inputs. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameterResponse?>?
  storageAccountSkuName,

  /// Address prefix for Managed virtual network. Default value for this input is 10.139. Not allowed in Serverless ComputeMode workspace.
  final pulumi.Input<WorkspaceCustomStringParameterResponse?>?
  vnetAddressPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amlWorkspaceId':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameterResponse,
            Map<String, dynamic>
          >(amlWorkspaceId, (value) => value.toMap()),
      'customPrivateSubnetName':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameterResponse,
            Map<String, dynamic>
          >(customPrivateSubnetName, (value) => value.toMap()),
      'customPublicSubnetName':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameterResponse,
            Map<String, dynamic>
          >(customPublicSubnetName, (value) => value.toMap()),
      'customVirtualNetworkId':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameterResponse,
            Map<String, dynamic>
          >(customVirtualNetworkId, (value) => value.toMap()),
      'enableNoPublicIp':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceNoPublicIPBooleanParameterResponse,
            Map<String, dynamic>
          >(enableNoPublicIp, (value) => value.toMap()),
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceEncryptionParameterResponse,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'loadBalancerBackendPoolName':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameterResponse,
            Map<String, dynamic>
          >(loadBalancerBackendPoolName, (value) => value.toMap()),
      'loadBalancerId':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameterResponse,
            Map<String, dynamic>
          >(loadBalancerId, (value) => value.toMap()),
      'natGatewayName':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameterResponse,
            Map<String, dynamic>
          >(natGatewayName, (value) => value.toMap()),
      'prepareEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomBooleanParameterResponse,
            Map<String, dynamic>
          >(prepareEncryption, (value) => value.toMap()),
      'publicIpName':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameterResponse,
            Map<String, dynamic>
          >(publicIpName, (value) => value.toMap()),
      'requireInfrastructureEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomBooleanParameterResponse,
            Map<String, dynamic>
          >(requireInfrastructureEncryption, (value) => value.toMap()),
      'resourceTags':
          pulumi.Input.mapInputValue<
            WorkspaceCustomObjectParameterResponse,
            Map<String, dynamic>
          >(resourceTags, (value) => value.toMap()),
      'storageAccountName':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameterResponse,
            Map<String, dynamic>
          >(storageAccountName, (value) => value.toMap()),
      'storageAccountSkuName':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameterResponse,
            Map<String, dynamic>
          >(storageAccountSkuName, (value) => value.toMap()),
      'vnetAddressPrefix':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceCustomStringParameterResponse,
            Map<String, dynamic>
          >(vnetAddressPrefix, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amlWorkspaceId: pulumi.decodeOptionalObjectInput(
        map['amlWorkspaceId'],
        WorkspaceCustomStringParameterResponse.fromMap,
      ),
      customPrivateSubnetName: pulumi.decodeOptionalObjectInput(
        map['customPrivateSubnetName'],
        WorkspaceCustomStringParameterResponse.fromMap,
      ),
      customPublicSubnetName: pulumi.decodeOptionalObjectInput(
        map['customPublicSubnetName'],
        WorkspaceCustomStringParameterResponse.fromMap,
      ),
      customVirtualNetworkId: pulumi.decodeOptionalObjectInput(
        map['customVirtualNetworkId'],
        WorkspaceCustomStringParameterResponse.fromMap,
      ),
      enableNoPublicIp: pulumi.decodeOptionalObjectInput(
        map['enableNoPublicIp'],
        WorkspaceNoPublicIPBooleanParameterResponse.fromMap,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        WorkspaceEncryptionParameterResponse.fromMap,
      ),
      loadBalancerBackendPoolName: pulumi.decodeOptionalObjectInput(
        map['loadBalancerBackendPoolName'],
        WorkspaceCustomStringParameterResponse.fromMap,
      ),
      loadBalancerId: pulumi.decodeOptionalObjectInput(
        map['loadBalancerId'],
        WorkspaceCustomStringParameterResponse.fromMap,
      ),
      natGatewayName: pulumi.decodeOptionalObjectInput(
        map['natGatewayName'],
        WorkspaceCustomStringParameterResponse.fromMap,
      ),
      prepareEncryption: pulumi.decodeOptionalObjectInput(
        map['prepareEncryption'],
        WorkspaceCustomBooleanParameterResponse.fromMap,
      ),
      publicIpName: pulumi.decodeOptionalObjectInput(
        map['publicIpName'],
        WorkspaceCustomStringParameterResponse.fromMap,
      ),
      requireInfrastructureEncryption: pulumi.decodeOptionalObjectInput(
        map['requireInfrastructureEncryption'],
        WorkspaceCustomBooleanParameterResponse.fromMap,
      ),
      resourceTags: pulumi.decodeObjectInput(
        map['resourceTags'],
        WorkspaceCustomObjectParameterResponse.fromMap,
      ),
      storageAccountName: pulumi.decodeOptionalObjectInput(
        map['storageAccountName'],
        WorkspaceCustomStringParameterResponse.fromMap,
      ),
      storageAccountSkuName: pulumi.decodeOptionalObjectInput(
        map['storageAccountSkuName'],
        WorkspaceCustomStringParameterResponse.fromMap,
      ),
      vnetAddressPrefix: pulumi.decodeOptionalObjectInput(
        map['vnetAddressPrefix'],
        WorkspaceCustomStringParameterResponse.fromMap,
      ),
    );
  }
}
