import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_backup_server_container_response.dart';
import 'azure_iaa_sclassic_compute_vmcontainer_response.dart';
import 'azure_iaa_scompute_vmcontainer_response.dart';
import 'azure_sql_container_response.dart';
import 'azure_sqlagworkload_container_protection_container_response.dart';
import 'azure_storage_container_response.dart';
import 'azure_vmapp_container_protection_container_response.dart';
import 'azure_workload_container_response.dart';
import 'dpm_container_response.dart';
import 'generic_container_response.dart';
import 'iaa_svmcontainer_response.dart';
import 'mab_container_response.dart';

/// Result data returned by getProtectionContainer.
class const GetProtectionContainerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Optional ETag.
  final String? eTag,

  /// Resource Id represents the complete path to the resource.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name associated with the resource.
  final String? name,

  /// ProtectionContainerResource properties
  final dynamic properties,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type represents the complete path of the form Namespace/ResourceType/ResourceType/...
  final String? type,
}) {
  /// Typed view of [properties].
  GetProtectionContainerResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetProtectionContainerResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'eTag': ?eTag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'properties': ?properties,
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
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'containerType' wire property.
sealed class GetProtectionContainerResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetProtectionContainerResultPropertiesUnion item => item,
    AzureBackupServerContainerResponse item =>
      GetProtectionContainerResultPropertiesUnionAsAzureBackupServerContainerResponse(
        item,
      ),
    AzureSqlContainerResponse item =>
      GetProtectionContainerResultPropertiesUnionAsAzureSqlContainerResponse(
        item,
      ),
    AzureWorkloadContainerResponse item =>
      GetProtectionContainerResultPropertiesUnionAsAzureWorkloadContainerResponse(
        item,
      ),
    DpmContainerResponse item =>
      GetProtectionContainerResultPropertiesUnionAsDpmContainerResponse(item),
    GenericContainerResponse item =>
      GetProtectionContainerResultPropertiesUnionAsGenericContainerResponse(
        item,
      ),
    IaaSVMContainerResponse item =>
      GetProtectionContainerResultPropertiesUnionAsIaaSVMContainerResponse(
        item,
      ),
    AzureIaaSClassicComputeVMContainerResponse item =>
      GetProtectionContainerResultPropertiesUnionAsAzureIaaSClassicComputeVMContainerResponse(
        item,
      ),
    AzureIaaSComputeVMContainerResponse item =>
      GetProtectionContainerResultPropertiesUnionAsAzureIaaSComputeVMContainerResponse(
        item,
      ),
    AzureSQLAGWorkloadContainerProtectionContainerResponse item =>
      GetProtectionContainerResultPropertiesUnionAsAzureSQLAGWorkloadContainerProtectionContainerResponse(
        item,
      ),
    AzureStorageContainerResponse item =>
      GetProtectionContainerResultPropertiesUnionAsAzureStorageContainerResponse(
        item,
      ),
    AzureVMAppContainerProtectionContainerResponse item =>
      GetProtectionContainerResultPropertiesUnionAsAzureVMAppContainerProtectionContainerResponse(
        item,
      ),
    MabContainerResponse item =>
      GetProtectionContainerResultPropertiesUnionAsMabContainerResponse(item),
    Map map => pulumi.decodeObject(
      map,
      GetProtectionContainerResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetProtectionContainerResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['containerType']) {
    'AzureBackupServerContainer' =>
      GetProtectionContainerResultPropertiesUnionAsAzureBackupServerContainerResponse(
        AzureBackupServerContainerResponse.fromMap(map),
      ),
    'AzureSqlContainer' =>
      GetProtectionContainerResultPropertiesUnionAsAzureSqlContainerResponse(
        AzureSqlContainerResponse.fromMap(map),
      ),
    'AzureWorkloadContainer' =>
      GetProtectionContainerResultPropertiesUnionAsAzureWorkloadContainerResponse(
        AzureWorkloadContainerResponse.fromMap(map),
      ),
    'DPMContainer' =>
      GetProtectionContainerResultPropertiesUnionAsDpmContainerResponse(
        DpmContainerResponse.fromMap(map),
      ),
    'GenericContainer' =>
      GetProtectionContainerResultPropertiesUnionAsGenericContainerResponse(
        GenericContainerResponse.fromMap(map),
      ),
    'IaasVMContainer' =>
      GetProtectionContainerResultPropertiesUnionAsIaaSVMContainerResponse(
        IaaSVMContainerResponse.fromMap(map),
      ),
    'Microsoft.ClassicCompute/virtualMachines' =>
      GetProtectionContainerResultPropertiesUnionAsAzureIaaSClassicComputeVMContainerResponse(
        AzureIaaSClassicComputeVMContainerResponse.fromMap(map),
      ),
    'Microsoft.Compute/virtualMachines' =>
      GetProtectionContainerResultPropertiesUnionAsAzureIaaSComputeVMContainerResponse(
        AzureIaaSComputeVMContainerResponse.fromMap(map),
      ),
    'SQLAGWorkLoadContainer' =>
      GetProtectionContainerResultPropertiesUnionAsAzureSQLAGWorkloadContainerProtectionContainerResponse(
        AzureSQLAGWorkloadContainerProtectionContainerResponse.fromMap(map),
      ),
    'StorageContainer' =>
      GetProtectionContainerResultPropertiesUnionAsAzureStorageContainerResponse(
        AzureStorageContainerResponse.fromMap(map),
      ),
    'VMAppContainer' =>
      GetProtectionContainerResultPropertiesUnionAsAzureVMAppContainerProtectionContainerResponse(
        AzureVMAppContainerProtectionContainerResponse.fromMap(map),
      ),
    'Windows' =>
      GetProtectionContainerResultPropertiesUnionAsMabContainerResponse(
        MabContainerResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetProtectionContainerResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetProtectionContainerResultPropertiesUnionAsAzureBackupServerContainerResponse(
  final AzureBackupServerContainerResponse value,
) extends GetProtectionContainerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'AzureBackupServerContainer',
    ...value.toMap(),
  };
}

final class const GetProtectionContainerResultPropertiesUnionAsAzureSqlContainerResponse(
  final AzureSqlContainerResponse value,
) extends GetProtectionContainerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'AzureSqlContainer',
    ...value.toMap(),
  };
}

final class const GetProtectionContainerResultPropertiesUnionAsAzureWorkloadContainerResponse(
  final AzureWorkloadContainerResponse value,
) extends GetProtectionContainerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'AzureWorkloadContainer',
    ...value.toMap(),
  };
}

final class const GetProtectionContainerResultPropertiesUnionAsDpmContainerResponse(
  final DpmContainerResponse value,
) extends GetProtectionContainerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'DPMContainer',
    ...value.toMap(),
  };
}

final class const GetProtectionContainerResultPropertiesUnionAsGenericContainerResponse(
  final GenericContainerResponse value,
) extends GetProtectionContainerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'GenericContainer',
    ...value.toMap(),
  };
}

final class const GetProtectionContainerResultPropertiesUnionAsIaaSVMContainerResponse(
  final IaaSVMContainerResponse value,
) extends GetProtectionContainerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'IaasVMContainer',
    ...value.toMap(),
  };
}

final class const GetProtectionContainerResultPropertiesUnionAsAzureIaaSClassicComputeVMContainerResponse(
  final AzureIaaSClassicComputeVMContainerResponse value,
) extends GetProtectionContainerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'Microsoft.ClassicCompute/virtualMachines',
    ...value.toMap(),
  };
}

final class const GetProtectionContainerResultPropertiesUnionAsAzureIaaSComputeVMContainerResponse(
  final AzureIaaSComputeVMContainerResponse value,
) extends GetProtectionContainerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'Microsoft.Compute/virtualMachines',
    ...value.toMap(),
  };
}

final class const GetProtectionContainerResultPropertiesUnionAsAzureSQLAGWorkloadContainerProtectionContainerResponse(
  final AzureSQLAGWorkloadContainerProtectionContainerResponse value,
) extends GetProtectionContainerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'SQLAGWorkLoadContainer',
    ...value.toMap(),
  };
}

final class const GetProtectionContainerResultPropertiesUnionAsAzureStorageContainerResponse(
  final AzureStorageContainerResponse value,
) extends GetProtectionContainerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'StorageContainer',
    ...value.toMap(),
  };
}

final class const GetProtectionContainerResultPropertiesUnionAsAzureVMAppContainerProtectionContainerResponse(
  final AzureVMAppContainerProtectionContainerResponse value,
) extends GetProtectionContainerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'VMAppContainer',
    ...value.toMap(),
  };
}

final class const GetProtectionContainerResultPropertiesUnionAsMabContainerResponse(
  final MabContainerResponse value,
) extends GetProtectionContainerResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'containerType': 'Windows',
    ...value.toMap(),
  };
}
