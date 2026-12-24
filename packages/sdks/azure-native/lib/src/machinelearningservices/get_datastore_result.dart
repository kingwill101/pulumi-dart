import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_datastore_response.dart';
import 'azure_data_lake_gen1_datastore_response.dart';
import 'azure_data_lake_gen2_datastore_response.dart';
import 'azure_file_datastore_response.dart';
import 'one_lake_datastore_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDatastore.
class const GetDatastoreResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// [Required] Additional attributes of the entity.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetDatastoreResultPropertiesUnion? get propertiesValue => pulumi
      .decodeOptional(properties, GetDatastoreResultPropertiesUnion.fromValue);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'datastoreType' wire property.
sealed class GetDatastoreResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetDatastoreResultPropertiesUnion item => item,
    AzureBlobDatastoreResponse item =>
      GetDatastoreResultPropertiesUnionAsAzureBlobDatastoreResponse(item),
    AzureDataLakeGen1DatastoreResponse item =>
      GetDatastoreResultPropertiesUnionAsAzureDataLakeGen1DatastoreResponse(
        item,
      ),
    AzureDataLakeGen2DatastoreResponse item =>
      GetDatastoreResultPropertiesUnionAsAzureDataLakeGen2DatastoreResponse(
        item,
      ),
    AzureFileDatastoreResponse item =>
      GetDatastoreResultPropertiesUnionAsAzureFileDatastoreResponse(item),
    OneLakeDatastoreResponse item =>
      GetDatastoreResultPropertiesUnionAsOneLakeDatastoreResponse(item),
    Map map => pulumi.decodeObject(
      map,
      GetDatastoreResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetDatastoreResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['datastoreType']) {
    'AzureBlob' =>
      GetDatastoreResultPropertiesUnionAsAzureBlobDatastoreResponse(
        AzureBlobDatastoreResponse.fromMap(map),
      ),
    'AzureDataLakeGen1' =>
      GetDatastoreResultPropertiesUnionAsAzureDataLakeGen1DatastoreResponse(
        AzureDataLakeGen1DatastoreResponse.fromMap(map),
      ),
    'AzureDataLakeGen2' =>
      GetDatastoreResultPropertiesUnionAsAzureDataLakeGen2DatastoreResponse(
        AzureDataLakeGen2DatastoreResponse.fromMap(map),
      ),
    'AzureFile' =>
      GetDatastoreResultPropertiesUnionAsAzureFileDatastoreResponse(
        AzureFileDatastoreResponse.fromMap(map),
      ),
    'OneLake' => GetDatastoreResultPropertiesUnionAsOneLakeDatastoreResponse(
      OneLakeDatastoreResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GetDatastoreResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetDatastoreResultPropertiesUnionAsAzureBlobDatastoreResponse(
  final AzureBlobDatastoreResponse value,
) extends GetDatastoreResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'datastoreType': 'AzureBlob',
    ...value.toMap(),
  };
}

final class const GetDatastoreResultPropertiesUnionAsAzureDataLakeGen1DatastoreResponse(
  final AzureDataLakeGen1DatastoreResponse value,
) extends GetDatastoreResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'datastoreType': 'AzureDataLakeGen1',
    ...value.toMap(),
  };
}

final class const GetDatastoreResultPropertiesUnionAsAzureDataLakeGen2DatastoreResponse(
  final AzureDataLakeGen2DatastoreResponse value,
) extends GetDatastoreResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'datastoreType': 'AzureDataLakeGen2',
    ...value.toMap(),
  };
}

final class const GetDatastoreResultPropertiesUnionAsAzureFileDatastoreResponse(
  final AzureFileDatastoreResponse value,
) extends GetDatastoreResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'datastoreType': 'AzureFile',
    ...value.toMap(),
  };
}

final class const GetDatastoreResultPropertiesUnionAsOneLakeDatastoreResponse(
  final OneLakeDatastoreResponse value,
) extends GetDatastoreResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'datastoreType': 'OneLake',
    ...value.toMap(),
  };
}
