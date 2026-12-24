import 'package:pulumi/pulumi.dart' as pulumi;

/// Policy for how namespace and files are recalled during FastDr.
enum InitialDownloadPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  namespaceOnly("NamespaceOnly"),
  namespaceThenModifiedFiles("NamespaceThenModifiedFiles"),
  avoidTieredFiles("AvoidTieredFiles");

  static InitialDownloadPolicy fromValue(String value) => switch (value) {
    "NamespaceOnly" => .namespaceOnly,
    "NamespaceThenModifiedFiles" => .namespaceThenModifiedFiles,
    "AvoidTieredFiles" => .avoidTieredFiles,
    _ => throw ArgumentError('Unknown InitialDownloadPolicy value: $value'),
  };
}
