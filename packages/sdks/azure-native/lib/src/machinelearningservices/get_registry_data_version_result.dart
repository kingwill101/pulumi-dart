import 'package:pulumi/pulumi.dart' as pulumi;

import 'mltable_data_response.dart';
import 'system_data_response.dart';
import 'uri_file_data_version_response.dart';
import 'uri_folder_data_version_response.dart';

/// Result data returned by getRegistryDataVersion.
class const GetRegistryDataVersionResult({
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
  GetRegistryDataVersionResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetRegistryDataVersionResultPropertiesUnion.fromValue,
      );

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

/// Typed variants selected by the 'dataType' wire property.
sealed class GetRegistryDataVersionResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetRegistryDataVersionResultPropertiesUnion item => item,
    MLTableDataResponse item =>
      GetRegistryDataVersionResultPropertiesUnionAsMLTableDataResponse(item),
    UriFileDataVersionResponse item =>
      GetRegistryDataVersionResultPropertiesUnionAsUriFileDataVersionResponse(
        item,
      ),
    UriFolderDataVersionResponse item =>
      GetRegistryDataVersionResultPropertiesUnionAsUriFolderDataVersionResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetRegistryDataVersionResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetRegistryDataVersionResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['dataType']) {
    'mltable' =>
      GetRegistryDataVersionResultPropertiesUnionAsMLTableDataResponse(
        MLTableDataResponse.fromMap(map),
      ),
    'uri_file' =>
      GetRegistryDataVersionResultPropertiesUnionAsUriFileDataVersionResponse(
        UriFileDataVersionResponse.fromMap(map),
      ),
    'uri_folder' =>
      GetRegistryDataVersionResultPropertiesUnionAsUriFolderDataVersionResponse(
        UriFolderDataVersionResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetRegistryDataVersionResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetRegistryDataVersionResultPropertiesUnionAsMLTableDataResponse(
  final MLTableDataResponse value,
) extends GetRegistryDataVersionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'mltable', ...value.toMap()};
}

final class const GetRegistryDataVersionResultPropertiesUnionAsUriFileDataVersionResponse(
  final UriFileDataVersionResponse value,
) extends GetRegistryDataVersionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'uri_file', ...value.toMap()};
}

final class const GetRegistryDataVersionResultPropertiesUnionAsUriFolderDataVersionResponse(
  final UriFolderDataVersionResponse value,
) extends GetRegistryDataVersionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'uri_folder', ...value.toMap()};
}
