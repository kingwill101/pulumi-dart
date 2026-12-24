import 'package:pulumi/pulumi.dart' as pulumi;

/// Extract status.
enum IntuneExtractStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueReady("Ready"),
  valueUploading("Uploading"),
  valueUploadFailed("UploadFailed"),
  valueExtractFailed("ExtractFailed"),
  valueNoDependencyApp("NoDependencyApp");

  static IntuneExtractStatus fromValue(String value) => switch (value) {
    "Ready" => .valueReady,
    "Uploading" => .valueUploading,
    "UploadFailed" => .valueUploadFailed,
    "ExtractFailed" => .valueExtractFailed,
    "NoDependencyApp" => .valueNoDependencyApp,
    _ => throw ArgumentError('Unknown IntuneExtractStatus value: $value'),
  };
}
