import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Specifies whether the argument is input or output. Can be set for procedures only.
enum ArgumentMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  in_("IN"),
  out("OUT"),
  inout("INOUT");

  static ArgumentMode fromValue(String value) => switch (value) {
    "MODE_UNSPECIFIED" => .modeUnspecified,
    "IN" => .in_,
    "OUT" => .out,
    "INOUT" => .inout,
    _ => throw ArgumentError('Unknown ArgumentMode value: $value'),
  };
}
