import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_fileshare_protected_item_response.dart';
import 'azure_iaa_sclassic_compute_vmprotected_item_response.dart';
import 'azure_iaa_scompute_vmprotected_item_response.dart';
import 'azure_iaa_svmprotected_item_response.dart';
import 'azure_sql_protected_item_response.dart';
import 'azure_vm_workload_protected_item_response.dart';
import 'azure_vm_workload_sapase_database_protected_item_response.dart';
import 'azure_vm_workload_saphana_database_protected_item_response.dart';
import 'azure_vm_workload_saphana_dbinstance_protected_item_response.dart';
import 'azure_vm_workload_sqldatabase_protected_item_response.dart';
import 'dpmprotected_item_response.dart';
import 'generic_protected_item_response.dart';
import 'mab_file_folder_protected_item_response.dart';

/// Result data returned by getProtectedItem.
class const GetProtectedItemResult({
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

  /// ProtectedItemResource properties
  final dynamic properties,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type represents the complete path of the form Namespace/ResourceType/ResourceType/...
  final String? type,
}) {
  /// Typed view of [properties].
  GetProtectedItemResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetProtectedItemResultPropertiesUnion.fromValue,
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

/// Typed variants selected by the 'protectedItemType' wire property.
sealed class GetProtectedItemResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetProtectedItemResultPropertiesUnion item => item,
    AzureFileshareProtectedItemResponse item =>
      GetProtectedItemResultPropertiesUnionAsAzureFileshareProtectedItemResponse(
        item,
      ),
    AzureIaaSVMProtectedItemResponse item =>
      GetProtectedItemResultPropertiesUnionAsAzureIaaSVMProtectedItemResponse(
        item,
      ),
    AzureVmWorkloadProtectedItemResponse item =>
      GetProtectedItemResultPropertiesUnionAsAzureVmWorkloadProtectedItemResponse(
        item,
      ),
    AzureVmWorkloadSAPAseDatabaseProtectedItemResponse item =>
      GetProtectedItemResultPropertiesUnionAsAzureVmWorkloadSAPAseDatabaseProtectedItemResponse(
        item,
      ),
    AzureVmWorkloadSAPHanaDBInstanceProtectedItemResponse item =>
      GetProtectedItemResultPropertiesUnionAsAzureVmWorkloadSAPHanaDBInstanceProtectedItemResponse(
        item,
      ),
    AzureVmWorkloadSAPHanaDatabaseProtectedItemResponse item =>
      GetProtectedItemResultPropertiesUnionAsAzureVmWorkloadSAPHanaDatabaseProtectedItemResponse(
        item,
      ),
    AzureVmWorkloadSQLDatabaseProtectedItemResponse item =>
      GetProtectedItemResultPropertiesUnionAsAzureVmWorkloadSQLDatabaseProtectedItemResponse(
        item,
      ),
    DPMProtectedItemResponse item =>
      GetProtectedItemResultPropertiesUnionAsDPMProtectedItemResponse(item),
    GenericProtectedItemResponse item =>
      GetProtectedItemResultPropertiesUnionAsGenericProtectedItemResponse(item),
    MabFileFolderProtectedItemResponse item =>
      GetProtectedItemResultPropertiesUnionAsMabFileFolderProtectedItemResponse(
        item,
      ),
    AzureIaaSClassicComputeVMProtectedItemResponse item =>
      GetProtectedItemResultPropertiesUnionAsAzureIaaSClassicComputeVMProtectedItemResponse(
        item,
      ),
    AzureIaaSComputeVMProtectedItemResponse item =>
      GetProtectedItemResultPropertiesUnionAsAzureIaaSComputeVMProtectedItemResponse(
        item,
      ),
    AzureSqlProtectedItemResponse item =>
      GetProtectedItemResultPropertiesUnionAsAzureSqlProtectedItemResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetProtectedItemResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetProtectedItemResultPropertiesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['protectedItemType']) {
    'AzureFileShareProtectedItem' =>
      GetProtectedItemResultPropertiesUnionAsAzureFileshareProtectedItemResponse(
        AzureFileshareProtectedItemResponse.fromMap(map),
      ),
    'AzureIaaSVMProtectedItem' =>
      GetProtectedItemResultPropertiesUnionAsAzureIaaSVMProtectedItemResponse(
        AzureIaaSVMProtectedItemResponse.fromMap(map),
      ),
    'AzureVmWorkloadProtectedItem' =>
      GetProtectedItemResultPropertiesUnionAsAzureVmWorkloadProtectedItemResponse(
        AzureVmWorkloadProtectedItemResponse.fromMap(map),
      ),
    'AzureVmWorkloadSAPAseDatabase' =>
      GetProtectedItemResultPropertiesUnionAsAzureVmWorkloadSAPAseDatabaseProtectedItemResponse(
        AzureVmWorkloadSAPAseDatabaseProtectedItemResponse.fromMap(map),
      ),
    'AzureVmWorkloadSAPHanaDBInstance' =>
      GetProtectedItemResultPropertiesUnionAsAzureVmWorkloadSAPHanaDBInstanceProtectedItemResponse(
        AzureVmWorkloadSAPHanaDBInstanceProtectedItemResponse.fromMap(map),
      ),
    'AzureVmWorkloadSAPHanaDatabase' =>
      GetProtectedItemResultPropertiesUnionAsAzureVmWorkloadSAPHanaDatabaseProtectedItemResponse(
        AzureVmWorkloadSAPHanaDatabaseProtectedItemResponse.fromMap(map),
      ),
    'AzureVmWorkloadSQLDatabase' =>
      GetProtectedItemResultPropertiesUnionAsAzureVmWorkloadSQLDatabaseProtectedItemResponse(
        AzureVmWorkloadSQLDatabaseProtectedItemResponse.fromMap(map),
      ),
    'DPMProtectedItem' =>
      GetProtectedItemResultPropertiesUnionAsDPMProtectedItemResponse(
        DPMProtectedItemResponse.fromMap(map),
      ),
    'GenericProtectedItem' =>
      GetProtectedItemResultPropertiesUnionAsGenericProtectedItemResponse(
        GenericProtectedItemResponse.fromMap(map),
      ),
    'MabFileFolderProtectedItem' =>
      GetProtectedItemResultPropertiesUnionAsMabFileFolderProtectedItemResponse(
        MabFileFolderProtectedItemResponse.fromMap(map),
      ),
    'Microsoft.ClassicCompute/virtualMachines' =>
      GetProtectedItemResultPropertiesUnionAsAzureIaaSClassicComputeVMProtectedItemResponse(
        AzureIaaSClassicComputeVMProtectedItemResponse.fromMap(map),
      ),
    'Microsoft.Compute/virtualMachines' =>
      GetProtectedItemResultPropertiesUnionAsAzureIaaSComputeVMProtectedItemResponse(
        AzureIaaSComputeVMProtectedItemResponse.fromMap(map),
      ),
    'Microsoft.Sql/servers/databases' =>
      GetProtectedItemResultPropertiesUnionAsAzureSqlProtectedItemResponse(
        AzureSqlProtectedItemResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetProtectedItemResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetProtectedItemResultPropertiesUnionAsAzureFileshareProtectedItemResponse(
  final AzureFileshareProtectedItemResponse value,
) extends GetProtectedItemResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'AzureFileShareProtectedItem',
    ...value.toMap(),
  };
}

final class const GetProtectedItemResultPropertiesUnionAsAzureIaaSVMProtectedItemResponse(
  final AzureIaaSVMProtectedItemResponse value,
) extends GetProtectedItemResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'AzureIaaSVMProtectedItem',
    ...value.toMap(),
  };
}

final class const GetProtectedItemResultPropertiesUnionAsAzureVmWorkloadProtectedItemResponse(
  final AzureVmWorkloadProtectedItemResponse value,
) extends GetProtectedItemResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'AzureVmWorkloadProtectedItem',
    ...value.toMap(),
  };
}

final class const GetProtectedItemResultPropertiesUnionAsAzureVmWorkloadSAPAseDatabaseProtectedItemResponse(
  final AzureVmWorkloadSAPAseDatabaseProtectedItemResponse value,
) extends GetProtectedItemResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'AzureVmWorkloadSAPAseDatabase',
    ...value.toMap(),
  };
}

final class const GetProtectedItemResultPropertiesUnionAsAzureVmWorkloadSAPHanaDBInstanceProtectedItemResponse(
  final AzureVmWorkloadSAPHanaDBInstanceProtectedItemResponse value,
) extends GetProtectedItemResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'AzureVmWorkloadSAPHanaDBInstance',
    ...value.toMap(),
  };
}

final class const GetProtectedItemResultPropertiesUnionAsAzureVmWorkloadSAPHanaDatabaseProtectedItemResponse(
  final AzureVmWorkloadSAPHanaDatabaseProtectedItemResponse value,
) extends GetProtectedItemResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'AzureVmWorkloadSAPHanaDatabase',
    ...value.toMap(),
  };
}

final class const GetProtectedItemResultPropertiesUnionAsAzureVmWorkloadSQLDatabaseProtectedItemResponse(
  final AzureVmWorkloadSQLDatabaseProtectedItemResponse value,
) extends GetProtectedItemResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'AzureVmWorkloadSQLDatabase',
    ...value.toMap(),
  };
}

final class const GetProtectedItemResultPropertiesUnionAsDPMProtectedItemResponse(
  final DPMProtectedItemResponse value,
) extends GetProtectedItemResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'DPMProtectedItem',
    ...value.toMap(),
  };
}

final class const GetProtectedItemResultPropertiesUnionAsGenericProtectedItemResponse(
  final GenericProtectedItemResponse value,
) extends GetProtectedItemResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'GenericProtectedItem',
    ...value.toMap(),
  };
}

final class const GetProtectedItemResultPropertiesUnionAsMabFileFolderProtectedItemResponse(
  final MabFileFolderProtectedItemResponse value,
) extends GetProtectedItemResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'MabFileFolderProtectedItem',
    ...value.toMap(),
  };
}

final class const GetProtectedItemResultPropertiesUnionAsAzureIaaSClassicComputeVMProtectedItemResponse(
  final AzureIaaSClassicComputeVMProtectedItemResponse value,
) extends GetProtectedItemResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'Microsoft.ClassicCompute/virtualMachines',
    ...value.toMap(),
  };
}

final class const GetProtectedItemResultPropertiesUnionAsAzureIaaSComputeVMProtectedItemResponse(
  final AzureIaaSComputeVMProtectedItemResponse value,
) extends GetProtectedItemResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'Microsoft.Compute/virtualMachines',
    ...value.toMap(),
  };
}

final class const GetProtectedItemResultPropertiesUnionAsAzureSqlProtectedItemResponse(
  final AzureSqlProtectedItemResponse value,
) extends GetProtectedItemResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectedItemType': 'Microsoft.Sql/servers/databases',
    ...value.toMap(),
  };
}
