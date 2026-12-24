import 'package:pulumi/pulumi.dart' as pulumi;

/// Provider of the volume.
enum VolumeProvider(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSFAzureFile("SFAzureFile");

  static VolumeProvider fromValue(String value) => switch (value) {
    "SFAzureFile" => .valueSFAzureFile,
    _ => throw ArgumentError('Unknown VolumeProvider value: $value'),
  };
}
