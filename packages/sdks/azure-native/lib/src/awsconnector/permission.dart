import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum Permission(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fULLCONTROL("FULL_CONTROL"),
  rEAD("READ"),
  rEADACP("READ_ACP"),
  wRITE("WRITE"),
  wRITEACP("WRITE_ACP");

  static Permission fromValue(String value) => switch (value) {
    "FULL_CONTROL" => .fULLCONTROL,
    "READ" => .rEAD,
    "READ_ACP" => .rEADACP,
    "WRITE" => .wRITE,
    "WRITE_ACP" => .wRITEACP,
    _ => throw ArgumentError('Unknown Permission value: $value'),
  };
}
