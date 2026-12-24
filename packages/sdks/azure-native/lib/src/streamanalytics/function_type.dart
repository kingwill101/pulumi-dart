import 'package:pulumi/pulumi.dart' as pulumi;

import 'aggregate_function_properties.dart';
import 'scalar_function_properties.dart';

/// A function object, containing all information associated with the named function. All functions are contained under a streaming job.
class const FunctionType({
  /// Resource name
  final pulumi.Input<String?>? name,

  /// The properties that are associated with a function.
  final pulumi.Input<dynamic>? properties,
}) {
  /// Typed view of [properties].
  pulumi.Output<FunctionTypePropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input => pulumi.decodeUnionInput<FunctionTypePropertiesUnion?>(
          input,
          (value) => value == null
              ? null
              : FunctionTypePropertiesUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'properties': ?properties};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class FunctionTypePropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FunctionTypePropertiesUnion item => item,
    AggregateFunctionProperties item =>
      FunctionTypePropertiesUnionAsAggregateFunctionProperties(item),
    ScalarFunctionProperties item =>
      FunctionTypePropertiesUnionAsScalarFunctionProperties(item),
    Map map => pulumi.decodeObject(map, FunctionTypePropertiesUnion.fromMap),
    _ => throw FormatException('Invalid FunctionTypePropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Aggregate' => FunctionTypePropertiesUnionAsAggregateFunctionProperties(
      AggregateFunctionProperties.fromMap(map),
    ),
    'Scalar' => FunctionTypePropertiesUnionAsScalarFunctionProperties(
      ScalarFunctionProperties.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown FunctionTypePropertiesUnion discriminator',
    ),
  };
}

final class const FunctionTypePropertiesUnionAsAggregateFunctionProperties(
  final AggregateFunctionProperties value,
) extends FunctionTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Aggregate', ...value.toMap()};
}

final class const FunctionTypePropertiesUnionAsScalarFunctionProperties(
  final ScalarFunctionProperties value,
) extends FunctionTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Scalar', ...value.toMap()};
}
