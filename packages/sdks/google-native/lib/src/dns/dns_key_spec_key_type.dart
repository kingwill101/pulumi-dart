import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether this is a key signing key (KSK) or a zone signing key (ZSK). Key signing keys have the Secure Entry Point flag set and, when active, are only used to sign resource record sets of type DNSKEY. Zone signing keys do not have the Secure Entry Point flag set and are used to sign all other types of resource record sets.
enum DnsKeySpecKeyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  keySigning("keySigning"),
  zoneSigning("zoneSigning");

  static DnsKeySpecKeyType fromValue(String value) => switch (value) {
    "keySigning" => .keySigning,
    "zoneSigning" => .zoneSigning,
    _ => throw ArgumentError('Unknown DnsKeySpecKeyType value: $value'),
  };
}
