import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_datastore.dart';
import 'azure_data_lake_gen1_datastore.dart';
import 'azure_data_lake_gen2_datastore.dart';
import 'azure_file_datastore.dart';
import 'one_lake_datastore.dart';

/// {@template pulumi_machinelearningservices_datastore_args_doc}
/// The set of arguments for Datastore.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_datastore_args_doc}
class const DatastoreArgs({
  /// Datastore name.
  final pulumi.Input<String?>? name,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Flag to skip validation.
  final pulumi.Input<bool?>? skipValidation,

  /// Azure Machine Learning Workspace Name
  required final pulumi.Input<String> workspaceName,
}) {
  /// Typed view of [properties].
  pulumi.Output<DatastoreArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<DatastoreArgsPropertiesUnion>(
        properties,
        DatastoreArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
      'skipValidation': ?skipValidation,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skipValidation: pulumi.decodeOptionalInput(
        map['skipValidation'],
        pulumi.decodeBool,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'datastoreType' wire property.
sealed class DatastoreArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DatastoreArgsPropertiesUnion item => item,
    AzureBlobDatastore item => DatastoreArgsPropertiesUnionAsAzureBlobDatastore(
      item,
    ),
    AzureDataLakeGen1Datastore item =>
      DatastoreArgsPropertiesUnionAsAzureDataLakeGen1Datastore(item),
    AzureDataLakeGen2Datastore item =>
      DatastoreArgsPropertiesUnionAsAzureDataLakeGen2Datastore(item),
    AzureFileDatastore item => DatastoreArgsPropertiesUnionAsAzureFileDatastore(
      item,
    ),
    OneLakeDatastore item => DatastoreArgsPropertiesUnionAsOneLakeDatastore(
      item,
    ),
    Map map => pulumi.decodeObject(map, DatastoreArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid DatastoreArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['datastoreType']) {
    'AzureBlob' => DatastoreArgsPropertiesUnionAsAzureBlobDatastore(
      AzureBlobDatastore.fromMap(map),
    ),
    'AzureDataLakeGen1' =>
      DatastoreArgsPropertiesUnionAsAzureDataLakeGen1Datastore(
        AzureDataLakeGen1Datastore.fromMap(map),
      ),
    'AzureDataLakeGen2' =>
      DatastoreArgsPropertiesUnionAsAzureDataLakeGen2Datastore(
        AzureDataLakeGen2Datastore.fromMap(map),
      ),
    'AzureFile' => DatastoreArgsPropertiesUnionAsAzureFileDatastore(
      AzureFileDatastore.fromMap(map),
    ),
    'OneLake' => DatastoreArgsPropertiesUnionAsOneLakeDatastore(
      OneLakeDatastore.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown DatastoreArgsPropertiesUnion discriminator',
    ),
  };
}

final class const DatastoreArgsPropertiesUnionAsAzureBlobDatastore(
  final AzureBlobDatastore value,
) extends DatastoreArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'datastoreType': 'AzureBlob',
    ...value.toMap(),
  };
}

final class const DatastoreArgsPropertiesUnionAsAzureDataLakeGen1Datastore(
  final AzureDataLakeGen1Datastore value,
) extends DatastoreArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'datastoreType': 'AzureDataLakeGen1',
    ...value.toMap(),
  };
}

final class const DatastoreArgsPropertiesUnionAsAzureDataLakeGen2Datastore(
  final AzureDataLakeGen2Datastore value,
) extends DatastoreArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'datastoreType': 'AzureDataLakeGen2',
    ...value.toMap(),
  };
}

final class const DatastoreArgsPropertiesUnionAsAzureFileDatastore(
  final AzureFileDatastore value,
) extends DatastoreArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'datastoreType': 'AzureFile',
    ...value.toMap(),
  };
}

final class const DatastoreArgsPropertiesUnionAsOneLakeDatastore(
  final OneLakeDatastore value,
) extends DatastoreArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'datastoreType': 'OneLake',
    ...value.toMap(),
  };
}
