import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the generation of the Power BI Embedded capacity. If no value is specified, the default value 'Gen2' is used. [Learn More](https://docs.microsoft.com/power-bi/developer/embedded/power-bi-embedded-generation-2)
enum Mode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gen1("Gen1"),
  gen2("Gen2");

  static Mode fromValue(String value) => switch (value) {
    "Gen1" => .gen1,
    "Gen2" => .gen2,
    _ => throw ArgumentError('Unknown Mode value: $value'),
  };
}
