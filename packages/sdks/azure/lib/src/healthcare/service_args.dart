// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_authentication_configuration.dart';
import 'service_cors_configuration.dart';
import 'service_identity.dart';

/// {@template pulumi_healthcare_service_service_args_doc}
/// The set of arguments for Service.
/// {@endtemplate}
/// {@macro pulumi_healthcare_service_service_args_doc}
class const ServiceArgs({
  /// A set of Azure object IDs that are allowed to access the Service. If not configured, the default value is the object id of the service principal or user that is running Terraform.
  final pulumi.Input<List<String>?>? accessPolicyObjectIds,

  /// An `authenticationConfiguration` block as defined below.
  final pulumi.Input<ServiceAuthenticationConfiguration?>?
  authenticationConfiguration,

  /// Specifies the name of the storage account which the operation configuration information is exported to.
  final pulumi.Input<String?>? configurationExportStorageAccountName,

  /// A `corsConfiguration` block as defined below.
  final pulumi.Input<ServiceCorsConfiguration?>? corsConfiguration,

  /// A versionless Key Vault Key ID for CMK encryption of the backing database. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** In order to use a `Custom Key` from Key Vault for encryption you must grant Azure Cosmos DB Service access to your key vault. For instructions on how to configure your Key Vault correctly please refer to the [product documentation](https://docs.microsoft.com/azure/cosmos-db/how-to-setup-cmk#add-an-access-policy-to-your-azure-key-vault-instance)
  final pulumi.Input<String?>? cosmosdbKeyVaultKeyVersionlessId,

  /// The provisioned throughput for the backing database. Range of `400`-`100000`. Defaults to `1000`.
  final pulumi.Input<int?>? cosmosdbThroughput,

  /// An `identity` block as defined below.
  final pulumi.Input<ServiceIdentity?>? identity,

  /// The type of the service. Values at time of publication are: `fhir`, `fhir-Stu3` and `fhir-R4`. Default value is `fhir`.
  final pulumi.Input<String?>? kind,

  /// Specifies the supported Azure Region where the Service should be created. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Not all locations support this resource. Some are `West US 2`, `North Central US`, and `UK West`.
  final pulumi.Input<String?>? location,

  /// The name of the service instance. Used for service endpoint, must be unique within the audience. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Whether public network access is enabled or disabled for this service instance. Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The name of the Resource Group in which to create the Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyObjectIds': ?accessPolicyObjectIds,
      'authenticationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAuthenticationConfiguration,
            Map<String, dynamic>
          >(authenticationConfiguration, (value) => value.toMap()),
      'configurationExportStorageAccountName':
          ?configurationExportStorageAccountName,
      'corsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceCorsConfiguration,
            Map<String, dynamic>
          >(corsConfiguration, (value) => value.toMap()),
      'cosmosdbKeyVaultKeyVersionlessId': ?cosmosdbKeyVaultKeyVersionlessId,
      'cosmosdbThroughput': ?cosmosdbThroughput,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyObjectIds: pulumi.decodeOptionalInput(
        map['accessPolicyObjectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authenticationConfiguration: pulumi.decodeOptionalObjectInput(
        map['authenticationConfiguration'],
        ServiceAuthenticationConfiguration.fromMap,
      ),
      configurationExportStorageAccountName: pulumi.decodeOptionalInput(
        map['configurationExportStorageAccountName'],
        pulumi.decodeString,
      ),
      corsConfiguration: pulumi.decodeOptionalObjectInput(
        map['corsConfiguration'],
        ServiceCorsConfiguration.fromMap,
      ),
      cosmosdbKeyVaultKeyVersionlessId: pulumi.decodeOptionalInput(
        map['cosmosdbKeyVaultKeyVersionlessId'],
        pulumi.decodeString,
      ),
      cosmosdbThroughput: pulumi.decodeOptionalInput(
        map['cosmosdbThroughput'],
        pulumi.decodeInt,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ServiceIdentity.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
