import 'package:pulumi/pulumi.dart' as pulumi;

/// The type used for authentication. Type: string.
enum AzureStorageAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  anonymous("Anonymous"),
  accountKey("AccountKey"),
  sasUri("SasUri"),
  servicePrincipal("ServicePrincipal"),
  msi("Msi");

  static AzureStorageAuthenticationType fromValue(String value) =>
      switch (value) {
        "Anonymous" => .anonymous,
        "AccountKey" => .accountKey,
        "SasUri" => .sasUri,
        "ServicePrincipal" => .servicePrincipal,
        "Msi" => .msi,
        _ => throw ArgumentError(
          'Unknown AzureStorageAuthenticationType value: $value',
        ),
      };
}
