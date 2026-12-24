import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the program year the volume license is for.
enum ProgramYear(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueYear1("Year 1"),
  valueYear2("Year 2"),
  valueYear3("Year 3");

  static ProgramYear fromValue(String value) => switch (value) {
    "Year 1" => .valueYear1,
    "Year 2" => .valueYear2,
    "Year 3" => .valueYear3,
    _ => throw ArgumentError('Unknown ProgramYear value: $value'),
  };
}
