import 'package:pulumi/pulumi.dart' as pulumi;

/// The medium on which the data is stored. Acceptable values today is only MEMORY or none. When none, the default will currently be backed by memory but could change over time. +optional
enum GoogleCloudRunV2EmptyDirVolumeSourceMedium(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  mediumUnspecified("MEDIUM_UNSPECIFIED"),
  memory("MEMORY");

  static GoogleCloudRunV2EmptyDirVolumeSourceMedium fromValue(String value) =>
      switch (value) {
        "MEDIUM_UNSPECIFIED" => .mediumUnspecified,
        "MEMORY" => .memory,
        _ => throw ArgumentError(
          'Unknown GoogleCloudRunV2EmptyDirVolumeSourceMedium value: $value',
        ),
      };
}
