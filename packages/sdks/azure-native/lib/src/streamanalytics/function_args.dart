import 'package:pulumi/pulumi.dart' as pulumi;

import 'aggregate_function_properties.dart';
import 'scalar_function_properties.dart';

/// {@template pulumi_streamanalytics_function_args_doc}
/// The set of arguments for Function.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_function_args_doc}
class const FunctionArgs({
  /// The name of the function.
  final pulumi.Input<String?>? functionName,

  /// The name of the streaming job.
  required final pulumi.Input<String> jobName,

  /// Resource name
  final pulumi.Input<String?>? name,

  /// The properties that are associated with a function.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [properties].
  pulumi.Output<FunctionArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input => pulumi.decodeUnionInput<FunctionArgsPropertiesUnion?>(
          input,
          (value) => value == null
              ? null
              : FunctionArgsPropertiesUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionName': ?functionName,
      'jobName': jobName,
      'name': ?name,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionName: pulumi.decodeOptionalInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class FunctionArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FunctionArgsPropertiesUnion item => item,
    AggregateFunctionProperties item =>
      FunctionArgsPropertiesUnionAsAggregateFunctionProperties(item),
    ScalarFunctionProperties item =>
      FunctionArgsPropertiesUnionAsScalarFunctionProperties(item),
    Map map => pulumi.decodeObject(map, FunctionArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid FunctionArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Aggregate' => FunctionArgsPropertiesUnionAsAggregateFunctionProperties(
      AggregateFunctionProperties.fromMap(map),
    ),
    'Scalar' => FunctionArgsPropertiesUnionAsScalarFunctionProperties(
      ScalarFunctionProperties.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown FunctionArgsPropertiesUnion discriminator',
    ),
  };
}

final class const FunctionArgsPropertiesUnionAsAggregateFunctionProperties(
  final AggregateFunctionProperties value,
) extends FunctionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Aggregate', ...value.toMap()};
}

final class const FunctionArgsPropertiesUnionAsScalarFunctionProperties(
  final ScalarFunctionProperties value,
) extends FunctionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Scalar', ...value.toMap()};
}
