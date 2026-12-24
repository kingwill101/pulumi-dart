import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The determinism level of the JavaScript UDF, if defined.
enum RoutineDeterminismLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  determinismLevelUnspecified("DETERMINISM_LEVEL_UNSPECIFIED"),
  deterministic("DETERMINISTIC"),
  notDeterministic("NOT_DETERMINISTIC");

  static RoutineDeterminismLevel fromValue(String value) => switch (value) {
    "DETERMINISM_LEVEL_UNSPECIFIED" => .determinismLevelUnspecified,
    "DETERMINISTIC" => .deterministic,
    "NOT_DETERMINISTIC" => .notDeterministic,
    _ => throw ArgumentError('Unknown RoutineDeterminismLevel value: $value'),
  };
}
