import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the operator
enum OperatorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFlux("Flux");

  static OperatorType fromValue(String value) => switch (value) {
    "Flux" => .valueFlux,
    _ => throw ArgumentError('Unknown OperatorType value: $value'),
  };
}
