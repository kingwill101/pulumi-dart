import 'package:pulumi/pulumi.dart' as pulumi;

/// The generation of the Application Configuration Service.
enum ConfigurationServiceGeneration(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGen1("Gen1"),
  valueGen2("Gen2");

  static ConfigurationServiceGeneration fromValue(String value) =>
      switch (value) {
        "Gen1" => .valueGen1,
        "Gen2" => .valueGen2,
        _ => throw ArgumentError(
          'Unknown ConfigurationServiceGeneration value: $value',
        ),
      };
}
