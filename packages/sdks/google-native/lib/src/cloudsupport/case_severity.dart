import 'package:pulumi/pulumi.dart' as pulumi;

/// REMOVED. The severity of this case. Use priority instead.
enum CaseSeverity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  severityUnspecified("SEVERITY_UNSPECIFIED"),
  s0("S0"),
  s1("S1"),
  s2("S2"),
  s3("S3"),
  s4("S4");

  static CaseSeverity fromValue(String value) => switch (value) {
    "SEVERITY_UNSPECIFIED" => .severityUnspecified,
    "S0" => .s0,
    "S1" => .s1,
    "S2" => .s2,
    "S3" => .s3,
    "S4" => .s4,
    _ => throw ArgumentError('Unknown CaseSeverity value: $value'),
  };
}
