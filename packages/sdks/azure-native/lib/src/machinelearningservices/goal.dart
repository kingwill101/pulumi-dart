import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Defines supported metric goals for hyperparameter tuning
enum Goal(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  minimize("Minimize"),
  maximize("Maximize");

  static Goal fromValue(String value) => switch (value) {
    "Minimize" => .minimize,
    "Maximize" => .maximize,
    _ => throw ArgumentError('Unknown Goal value: $value'),
  };
}
