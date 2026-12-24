import 'package:pulumi/pulumi.dart' as pulumi;

/// Trusted attributes supplied by any service that owns resources and uses the IAM system for access control.
enum ConditionSys(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  noAttr("NO_ATTR"),
  region("REGION"),
  service("SERVICE"),
  name("NAME"),
  ip("IP");

  static ConditionSys fromValue(String value) => switch (value) {
    "NO_ATTR" => .noAttr,
    "REGION" => .region,
    "SERVICE" => .service,
    "NAME" => .name,
    "IP" => .ip,
    _ => throw ArgumentError('Unknown ConditionSys value: $value'),
  };
}
