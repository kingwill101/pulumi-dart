import 'package:pulumi/pulumi.dart' as pulumi;

/// Location of the resource.
enum Location(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGlobal("global");

  static Location fromValue(String value) => switch (value) {
    "global" => .valueGlobal,
    _ => throw ArgumentError('Unknown Location value: $value'),
  };
}
