import 'package:pulumi/pulumi.dart' as pulumi;

/// When you provide a [qualified Amazon Resource Name (ARN)](https://docs.aws.amazon.com/lambda/latest/dg/configuration-versions.html#versioning-versions-using), this response element indicates whether SnapStart is activated for the specified function version.
enum SnapStartResponseOptimizationStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  off("Off"),
  on("On");

  static SnapStartResponseOptimizationStatus fromValue(String value) =>
      switch (value) {
        "Off" => .off,
        "On" => .on,
        _ => throw ArgumentError(
          'Unknown SnapStartResponseOptimizationStatus value: $value',
        ),
      };
}
