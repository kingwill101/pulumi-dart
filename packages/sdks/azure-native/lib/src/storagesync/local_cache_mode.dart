import 'package:pulumi/pulumi.dart' as pulumi;

/// Policy for enabling follow-the-sun business models: link local cache to cloud behavior to pre-populate before local access.
enum LocalCacheMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  downloadNewAndModifiedFiles("DownloadNewAndModifiedFiles"),
  updateLocallyCachedFiles("UpdateLocallyCachedFiles");

  static LocalCacheMode fromValue(String value) => switch (value) {
    "DownloadNewAndModifiedFiles" => .downloadNewAndModifiedFiles,
    "UpdateLocallyCachedFiles" => .updateLocallyCachedFiles,
    _ => throw ArgumentError('Unknown LocalCacheMode value: $value'),
  };
}
