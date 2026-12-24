import 'package:pulumi/pulumi.dart' as pulumi;

/// This is deprecated and has no effect. Do not use.
enum ConditionSysComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ip("IP"),
  name("NAME"),
  noAttr("NO_ATTR"),
  region("REGION"),
  service("SERVICE");

  static ConditionSysComputeBeta fromValue(String value) => switch (value) {
    "IP" => .ip,
    "NAME" => .name,
    "NO_ATTR" => .noAttr,
    "REGION" => .region,
    "SERVICE" => .service,
    _ => throw ArgumentError('Unknown ConditionSysComputeBeta value: $value'),
  };
}
