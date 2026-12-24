import 'package:pulumi/pulumi.dart' as pulumi;

/// The instance size of this the instance configuration.
enum InstanceConfigInstanceSize(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  instanceSizeUnspecified("INSTANCE_SIZE_UNSPECIFIED"),
  standardSmall("STANDARD_SMALL"),
  standardMedium("STANDARD_MEDIUM"),
  standardLarge("STANDARD_LARGE"),
  standardXlarge("STANDARD_XLARGE"),
  standard2xlarge("STANDARD_2XLARGE"),
  standard3xlarge("STANDARD_3XLARGE"),
  devXsmall("DEV_XSMALL");

  static InstanceConfigInstanceSize fromValue(String value) => switch (value) {
    "INSTANCE_SIZE_UNSPECIFIED" => .instanceSizeUnspecified,
    "STANDARD_SMALL" => .standardSmall,
    "STANDARD_MEDIUM" => .standardMedium,
    "STANDARD_LARGE" => .standardLarge,
    "STANDARD_XLARGE" => .standardXlarge,
    "STANDARD_2XLARGE" => .standard2xlarge,
    "STANDARD_3XLARGE" => .standard3xlarge,
    "DEV_XSMALL" => .devXsmall,
    _ => throw ArgumentError(
      'Unknown InstanceConfigInstanceSize value: $value',
    ),
  };
}
