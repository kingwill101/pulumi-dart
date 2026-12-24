import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_configuration_response.dart';
import 'deployment_with_osconfiguration_response.dart';
import 'discovery_configuration_response.dart';
import 'managed_rgconfiguration_response.dart';
import 'sapvirtual_instance_error_response.dart';
import 'sapvirtual_instance_identity_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSapVirtualInstance.
class const GetSapVirtualInstanceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Defines if the SAP system is being created using Azure Center for SAP solutions (ACSS) or if an existing SAP system is being registered with ACSS
  final dynamic configuration,

  /// Defines the environment type - Production/Non Production.
  final String? environment,

  /// Indicates any errors on the Virtual Instance for SAP solutions resource.
  final SAPVirtualInstanceErrorResponse? errors,

  /// Defines the health of SAP Instances.
  final String? health,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The managed service identities assigned to this resource.
  final SAPVirtualInstanceIdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// Managed resource group configuration
  final ManagedRGConfigurationResponse? managedResourceGroupConfiguration,

  /// Specifies the network access configuration for the resources that will be deployed in the Managed Resource Group. The options to choose from are Public and Private. If 'Private' is chosen, the Storage Account service tag should be enabled on the subnets in which the SAP VMs exist. This is required for establishing connectivity between VM extensions and the managed resource group storage account. This setting is currently applicable only to Storage Account. Learn more here https://go.microsoft.com/fwlink/?linkid=2247228
  final String? managedResourcesNetworkAccessType,

  /// The name of the resource
  final String? name,

  /// Defines the provisioning states.
  final String? provisioningState,

  /// Defines the SAP Product type.
  final String? sapProduct,

  /// Defines the Virtual Instance for SAP state.
  final String? state,

  /// Defines the SAP Instance status.
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [configuration].
  GetSapVirtualInstanceResultConfigurationUnion? get configurationValue =>
      pulumi.decodeOptional(
        configuration,
        GetSapVirtualInstanceResultConfigurationUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'configuration': ?configuration,
      'environment': ?environment,
      'errors': ?errors?.toMap(),
      'health': ?health,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'managedResourceGroupConfiguration': ?managedResourceGroupConfiguration
          ?.toMap(),
      'managedResourcesNetworkAccessType': ?managedResourcesNetworkAccessType,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sapProduct': ?sapProduct,
      'state': ?state,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      configuration: pulumi.decodeOptional(
        map['configuration'],
        (value) => value,
      ),
      environment: pulumi.decodeOptional(
        map['environment'],
        pulumi.decodeString,
      ),
      errors: pulumi.decodeNullableObject(
        map['errors'],
        SAPVirtualInstanceErrorResponse.fromMap,
      ),
      health: pulumi.decodeOptional(map['health'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        SAPVirtualInstanceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedResourceGroupConfiguration: pulumi.decodeNullableObject(
        map['managedResourceGroupConfiguration'],
        ManagedRGConfigurationResponse.fromMap,
      ),
      managedResourcesNetworkAccessType: pulumi.decodeOptional(
        map['managedResourcesNetworkAccessType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sapProduct: pulumi.decodeOptional(map['sapProduct'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'configurationType' wire property.
sealed class GetSapVirtualInstanceResultConfigurationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetSapVirtualInstanceResultConfigurationUnion item => item,
    DeploymentConfigurationResponse item =>
      GetSapVirtualInstanceResultConfigurationUnionAsDeploymentConfigurationResponse(
        item,
      ),
    DeploymentWithOSConfigurationResponse item =>
      GetSapVirtualInstanceResultConfigurationUnionAsDeploymentWithOSConfigurationResponse(
        item,
      ),
    DiscoveryConfigurationResponse item =>
      GetSapVirtualInstanceResultConfigurationUnionAsDiscoveryConfigurationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetSapVirtualInstanceResultConfigurationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetSapVirtualInstanceResultConfigurationUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['configurationType']) {
    'Deployment' =>
      GetSapVirtualInstanceResultConfigurationUnionAsDeploymentConfigurationResponse(
        DeploymentConfigurationResponse.fromMap(map),
      ),
    'DeploymentWithOSConfig' =>
      GetSapVirtualInstanceResultConfigurationUnionAsDeploymentWithOSConfigurationResponse(
        DeploymentWithOSConfigurationResponse.fromMap(map),
      ),
    'Discovery' =>
      GetSapVirtualInstanceResultConfigurationUnionAsDiscoveryConfigurationResponse(
        DiscoveryConfigurationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetSapVirtualInstanceResultConfigurationUnion discriminator',
    ),
  };
}

final class const GetSapVirtualInstanceResultConfigurationUnionAsDeploymentConfigurationResponse(
  final DeploymentConfigurationResponse value,
) extends GetSapVirtualInstanceResultConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'configurationType': 'Deployment',
    ...value.toMap(),
  };
}

final class const GetSapVirtualInstanceResultConfigurationUnionAsDeploymentWithOSConfigurationResponse(
  final DeploymentWithOSConfigurationResponse value,
) extends GetSapVirtualInstanceResultConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'configurationType': 'DeploymentWithOSConfig',
    ...value.toMap(),
  };
}

final class const GetSapVirtualInstanceResultConfigurationUnionAsDiscoveryConfigurationResponse(
  final DiscoveryConfigurationResponse value,
) extends GetSapVirtualInstanceResultConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'configurationType': 'Discovery',
    ...value.toMap(),
  };
}
