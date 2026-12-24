import 'package:pulumi/pulumi.dart' as pulumi;

import 'aggregate_function_properties_response.dart';
import 'scalar_function_properties_response.dart';

/// A function object, containing all information associated with the named function. All functions are contained under a streaming job.
class const FunctionResponse({
  /// Resource Id
  required final pulumi.Input<String> id,

  /// Resource name
  final pulumi.Input<String?>? name,

  /// The properties that are associated with a function.
  final pulumi.Input<dynamic>? properties,

  /// Resource type
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [properties].
  pulumi.Output<FunctionResponsePropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<FunctionResponsePropertiesUnion?>(
            input,
            (value) => value == null
                ? null
                : FunctionResponsePropertiesUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': ?name,
      'properties': ?properties,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class FunctionResponsePropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FunctionResponsePropertiesUnion item => item,
    AggregateFunctionPropertiesResponse item =>
      FunctionResponsePropertiesUnionAsAggregateFunctionPropertiesResponse(
        item,
      ),
    ScalarFunctionPropertiesResponse item =>
      FunctionResponsePropertiesUnionAsScalarFunctionPropertiesResponse(item),
    Map map => pulumi.decodeObject(
      map,
      FunctionResponsePropertiesUnion.fromMap,
    ),
    _ => throw FormatException('Invalid FunctionResponsePropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Aggregate' =>
      FunctionResponsePropertiesUnionAsAggregateFunctionPropertiesResponse(
        AggregateFunctionPropertiesResponse.fromMap(map),
      ),
    'Scalar' =>
      FunctionResponsePropertiesUnionAsScalarFunctionPropertiesResponse(
        ScalarFunctionPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown FunctionResponsePropertiesUnion discriminator',
    ),
  };
}

final class const FunctionResponsePropertiesUnionAsAggregateFunctionPropertiesResponse(
  final AggregateFunctionPropertiesResponse value,
) extends FunctionResponsePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Aggregate', ...value.toMap()};
}

final class const FunctionResponsePropertiesUnionAsScalarFunctionPropertiesResponse(
  final ScalarFunctionPropertiesResponse value,
) extends FunctionResponsePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Scalar', ...value.toMap()};
}
