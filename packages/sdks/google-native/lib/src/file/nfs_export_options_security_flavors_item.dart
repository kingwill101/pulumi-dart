import 'package:pulumi/pulumi.dart' as pulumi;

enum NfsExportOptionsSecurityFlavorsItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  securityFlavorUnspecified("SECURITY_FLAVOR_UNSPECIFIED"),
  authSys("AUTH_SYS"),
  krb5("KRB5"),
  krb5i("KRB5I"),
  krb5p("KRB5P");

  static NfsExportOptionsSecurityFlavorsItem fromValue(String value) =>
      switch (value) {
        "SECURITY_FLAVOR_UNSPECIFIED" => .securityFlavorUnspecified,
        "AUTH_SYS" => .authSys,
        "KRB5" => .krb5,
        "KRB5I" => .krb5i,
        "KRB5P" => .krb5p,
        _ => throw ArgumentError(
          'Unknown NfsExportOptionsSecurityFlavorsItem value: $value',
        ),
      };
}
