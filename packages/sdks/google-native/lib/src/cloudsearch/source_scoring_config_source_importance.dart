import 'package:pulumi/pulumi.dart' as pulumi;

/// Importance of the source.
enum SourceScoringConfigSourceImportance(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("DEFAULT"),
  low("LOW"),
  high("HIGH");

  static SourceScoringConfigSourceImportance fromValue(String value) =>
      switch (value) {
        "DEFAULT" => .default_,
        "LOW" => .low,
        "HIGH" => .high,
        _ => throw ArgumentError(
          'Unknown SourceScoringConfigSourceImportance value: $value',
        ),
      };
}
