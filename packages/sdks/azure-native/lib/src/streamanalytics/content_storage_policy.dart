import 'package:pulumi/pulumi.dart' as pulumi;

/// Valid values are JobStorageAccount and SystemAccount. If set to JobStorageAccount, this requires the user to also specify jobStorageAccount property. .
enum ContentStoragePolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAccount("SystemAccount"),
  valueJobStorageAccount("JobStorageAccount");

  static ContentStoragePolicy fromValue(String value) => switch (value) {
    "SystemAccount" => .valueSystemAccount,
    "JobStorageAccount" => .valueJobStorageAccount,
    _ => throw ArgumentError('Unknown ContentStoragePolicy value: $value'),
  };
}
