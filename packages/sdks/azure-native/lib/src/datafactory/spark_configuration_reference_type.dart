import 'package:pulumi/pulumi.dart' as pulumi;

/// Spark configuration reference type.
enum SparkConfigurationReferenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sparkConfigurationReference("SparkConfigurationReference");

  static SparkConfigurationReferenceType fromValue(String value) =>
      switch (value) {
        "SparkConfigurationReference" => .sparkConfigurationReference,
        _ => throw ArgumentError(
          'Unknown SparkConfigurationReferenceType value: $value',
        ),
      };
}
