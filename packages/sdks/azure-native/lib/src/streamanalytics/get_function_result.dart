import 'package:pulumi/pulumi.dart' as pulumi;

import 'aggregate_function_properties_response.dart';
import 'scalar_function_properties_response.dart';

/// Result data returned by getFunction.
class const GetFunctionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource Id
  final String? id,

  /// Resource name
  final String? name,

  /// The properties that are associated with a function.
  final dynamic properties,

  /// Resource type
  final String? type,
}) {
  /// Typed view of [properties].
  GetFunctionResultPropertiesUnion? get propertiesValue => pulumi
      .decodeOptional(properties, GetFunctionResultPropertiesUnion.fromValue);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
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
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetFunctionResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetFunctionResultPropertiesUnion item => item,
    AggregateFunctionPropertiesResponse item =>
      GetFunctionResultPropertiesUnionAsAggregateFunctionPropertiesResponse(
        item,
      ),
    ScalarFunctionPropertiesResponse item =>
      GetFunctionResultPropertiesUnionAsScalarFunctionPropertiesResponse(item),
    Map map => pulumi.decodeObject(
      map,
      GetFunctionResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetFunctionResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Aggregate' =>
      GetFunctionResultPropertiesUnionAsAggregateFunctionPropertiesResponse(
        AggregateFunctionPropertiesResponse.fromMap(map),
      ),
    'Scalar' =>
      GetFunctionResultPropertiesUnionAsScalarFunctionPropertiesResponse(
        ScalarFunctionPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetFunctionResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetFunctionResultPropertiesUnionAsAggregateFunctionPropertiesResponse(
  final AggregateFunctionPropertiesResponse value,
) extends GetFunctionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Aggregate', ...value.toMap()};
}

final class const GetFunctionResultPropertiesUnionAsScalarFunctionPropertiesResponse(
  final ScalarFunctionPropertiesResponse value,
) extends GetFunctionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Scalar', ...value.toMap()};
}
