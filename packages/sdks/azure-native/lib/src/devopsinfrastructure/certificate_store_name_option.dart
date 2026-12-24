import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of the certificate store to use on the machine, currently 'My' and 'Root' are supported.
enum CertificateStoreNameOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  my("My"),
  root("Root");

  static CertificateStoreNameOption fromValue(String value) => switch (value) {
    "My" => .my,
    "Root" => .root,
    _ => throw ArgumentError(
      'Unknown CertificateStoreNameOption value: $value',
    ),
  };
}
