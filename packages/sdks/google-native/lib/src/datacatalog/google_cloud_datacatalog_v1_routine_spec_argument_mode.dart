import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether the argument is input or output.
enum GoogleCloudDatacatalogV1RoutineSpecArgumentMode(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  in_("IN"),
  out("OUT"),
  inout("INOUT");

  static GoogleCloudDatacatalogV1RoutineSpecArgumentMode fromValue(
    String value,
  ) => switch (value) {
    "MODE_UNSPECIFIED" => .modeUnspecified,
    "IN" => .in_,
    "OUT" => .out,
    "INOUT" => .inout,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDatacatalogV1RoutineSpecArgumentMode value: $value',
    ),
  };
}
