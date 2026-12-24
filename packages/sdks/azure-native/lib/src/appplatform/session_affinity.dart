import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the affinity, set this to Cookie to enable session affinity.
enum SessionAffinity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCookie("Cookie"),
  valueNone("None");

  static SessionAffinity fromValue(String value) => switch (value) {
    "Cookie" => .valueCookie,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown SessionAffinity value: $value'),
  };
}
