import 'package:pulumi/pulumi.dart' as pulumi;

import 'mltable_data.dart';
import 'uri_file_data_version.dart';
import 'uri_folder_data_version.dart';

/// {@template pulumi_machinelearningservices_registry_data_version_args_doc}
/// The set of arguments for RegistryDataVersion.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_registry_data_version_args_doc}
class const RegistryDataVersionArgs({
  /// Container name.
  required final pulumi.Input<String> name,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<dynamic> properties,

  /// Name of Azure Machine Learning registry. This is case-insensitive
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Version identifier.
  final pulumi.Input<String?>? version,
}) {
  /// Typed view of [properties].
  pulumi.Output<RegistryDataVersionArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<RegistryDataVersionArgsPropertiesUnion>(
        properties,
        RegistryDataVersionArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties': properties,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'dataType' wire property.
sealed class RegistryDataVersionArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RegistryDataVersionArgsPropertiesUnion item => item,
    MLTableData item => RegistryDataVersionArgsPropertiesUnionAsMLTableData(
      item,
    ),
    UriFileDataVersion item =>
      RegistryDataVersionArgsPropertiesUnionAsUriFileDataVersion(item),
    UriFolderDataVersion item =>
      RegistryDataVersionArgsPropertiesUnionAsUriFolderDataVersion(item),
    Map map => pulumi.decodeObject(
      map,
      RegistryDataVersionArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RegistryDataVersionArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['dataType']) {
    'mltable' => RegistryDataVersionArgsPropertiesUnionAsMLTableData(
      MLTableData.fromMap(map),
    ),
    'uri_file' => RegistryDataVersionArgsPropertiesUnionAsUriFileDataVersion(
      UriFileDataVersion.fromMap(map),
    ),
    'uri_folder' =>
      RegistryDataVersionArgsPropertiesUnionAsUriFolderDataVersion(
        UriFolderDataVersion.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RegistryDataVersionArgsPropertiesUnion discriminator',
    ),
  };
}

final class const RegistryDataVersionArgsPropertiesUnionAsMLTableData(
  final MLTableData value,
) extends RegistryDataVersionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'mltable', ...value.toMap()};
}

final class const RegistryDataVersionArgsPropertiesUnionAsUriFileDataVersion(
  final UriFileDataVersion value,
) extends RegistryDataVersionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'uri_file', ...value.toMap()};
}

final class const RegistryDataVersionArgsPropertiesUnionAsUriFolderDataVersion(
  final UriFolderDataVersion value,
) extends RegistryDataVersionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'uri_folder', ...value.toMap()};
}
