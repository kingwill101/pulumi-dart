import 'package:pulumi/pulumi.dart' as pulumi;

/// The deployment type
enum EdgeActionVersionDeploymentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  zip("zip"),
  file("file"),
  others("others");

  static EdgeActionVersionDeploymentType fromValue(String value) =>
      switch (value) {
        "zip" => .zip,
        "file" => .file,
        "others" => .others,
        _ => throw ArgumentError(
          'Unknown EdgeActionVersionDeploymentType value: $value',
        ),
      };
}
