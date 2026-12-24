import 'package:pulumi/pulumi.dart' as pulumi;

/// The managed instance's authentication metadata lookup mode.
enum AuthMetadataLookupModes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureAD("AzureAD"),
  valuePaired("Paired"),
  valueWindows("Windows");

  static AuthMetadataLookupModes fromValue(String value) => switch (value) {
    "AzureAD" => .valueAzureAD,
    "Paired" => .valuePaired,
    "Windows" => .valueWindows,
    _ => throw ArgumentError('Unknown AuthMetadataLookupModes value: $value'),
  };
}
