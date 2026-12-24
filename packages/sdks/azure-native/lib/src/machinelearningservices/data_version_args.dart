import 'package:pulumi/pulumi.dart' as pulumi;

import 'mltable_data.dart';
import 'uri_file_data_version.dart';
import 'uri_folder_data_version.dart';

/// {@template pulumi_machinelearningservices_data_version_args_doc}
/// The set of arguments for DataVersion.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_data_version_args_doc}
class const DataVersionArgs({
  /// Container name.
  required final pulumi.Input<String> name,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Version identifier.
  final pulumi.Input<String?>? version,

  /// Name of Azure Machine Learning workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  /// Typed view of [properties].
  pulumi.Output<DataVersionArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<DataVersionArgsPropertiesUnion>(
        properties,
        DataVersionArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
      'version': ?version,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'dataType' wire property.
sealed class DataVersionArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataVersionArgsPropertiesUnion item => item,
    MLTableData item => DataVersionArgsPropertiesUnionAsMLTableData(item),
    UriFileDataVersion item =>
      DataVersionArgsPropertiesUnionAsUriFileDataVersion(item),
    UriFolderDataVersion item =>
      DataVersionArgsPropertiesUnionAsUriFolderDataVersion(item),
    Map map => pulumi.decodeObject(map, DataVersionArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid DataVersionArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['dataType']) {
    'mltable' => DataVersionArgsPropertiesUnionAsMLTableData(
      MLTableData.fromMap(map),
    ),
    'uri_file' => DataVersionArgsPropertiesUnionAsUriFileDataVersion(
      UriFileDataVersion.fromMap(map),
    ),
    'uri_folder' => DataVersionArgsPropertiesUnionAsUriFolderDataVersion(
      UriFolderDataVersion.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown DataVersionArgsPropertiesUnion discriminator',
    ),
  };
}

final class const DataVersionArgsPropertiesUnionAsMLTableData(
  final MLTableData value,
) extends DataVersionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'mltable', ...value.toMap()};
}

final class const DataVersionArgsPropertiesUnionAsUriFileDataVersion(
  final UriFileDataVersion value,
) extends DataVersionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'uri_file', ...value.toMap()};
}

final class const DataVersionArgsPropertiesUnionAsUriFolderDataVersion(
  final UriFolderDataVersion value,
) extends DataVersionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'uri_folder', ...value.toMap()};
}
