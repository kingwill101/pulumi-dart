import 'package:pulumi/pulumi.dart' as pulumi;

/// Preset option controlling parameters for speed-precision trade-off when querying for examples. If omitted, defaults to `PRECISE`.
enum GoogleCloudAiplatformV1beta1PresetsQuery(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  precise("PRECISE"),
  fast("FAST");

  static GoogleCloudAiplatformV1beta1PresetsQuery fromValue(String value) =>
      switch (value) {
        "PRECISE" => .precise,
        "FAST" => .fast,
        _ => throw ArgumentError(
          'Unknown GoogleCloudAiplatformV1beta1PresetsQuery value: $value',
        ),
      };
}
