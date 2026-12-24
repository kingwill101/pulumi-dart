import 'package:pulumi/pulumi.dart' as pulumi;

/// The pass name. Currently, the only allowable value is OobeSystem.
enum PassName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOobeSystem("OobeSystem");

  static PassName fromValue(String value) => switch (value) {
    "OobeSystem" => .valueOobeSystem,
    _ => throw ArgumentError('Unknown PassName value: $value'),
  };
}
