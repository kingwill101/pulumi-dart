import 'package:pulumi/pulumi.dart' as pulumi;

import 'stateful_service_properties_response.dart';
import 'stateless_service_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getManagedClusterService.
class const GetManagedClusterServiceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Azure resource identifier.
  final String? id,

  /// Resource location depends on the parent resource.
  final String? location,

  /// Azure resource name.
  final String? name,

  /// The service resource properties.
  final dynamic properties,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Azure resource tags.
  final Map<String, String>? tags,

  /// Azure resource type.
  final String? type,
}) {
  /// Typed view of [properties].
  GetManagedClusterServiceResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetManagedClusterServiceResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'properties': ?properties,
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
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

/// Typed variants selected by the 'serviceKind' wire property.
sealed class GetManagedClusterServiceResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetManagedClusterServiceResultPropertiesUnion item => item,
    StatefulServicePropertiesResponse item =>
      GetManagedClusterServiceResultPropertiesUnionAsStatefulServicePropertiesResponse(
        item,
      ),
    StatelessServicePropertiesResponse item =>
      GetManagedClusterServiceResultPropertiesUnionAsStatelessServicePropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetManagedClusterServiceResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetManagedClusterServiceResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['serviceKind']) {
    'Stateful' =>
      GetManagedClusterServiceResultPropertiesUnionAsStatefulServicePropertiesResponse(
        StatefulServicePropertiesResponse.fromMap(map),
      ),
    'Stateless' =>
      GetManagedClusterServiceResultPropertiesUnionAsStatelessServicePropertiesResponse(
        StatelessServicePropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetManagedClusterServiceResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetManagedClusterServiceResultPropertiesUnionAsStatefulServicePropertiesResponse(
  final StatefulServicePropertiesResponse value,
) extends GetManagedClusterServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'serviceKind': 'Stateful', ...value.toMap()};
}

final class const GetManagedClusterServiceResultPropertiesUnionAsStatelessServicePropertiesResponse(
  final StatelessServicePropertiesResponse value,
) extends GetManagedClusterServiceResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'serviceKind': 'Stateless',
    ...value.toMap(),
  };
}
