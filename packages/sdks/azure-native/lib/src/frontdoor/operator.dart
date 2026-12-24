import 'package:pulumi/pulumi.dart' as pulumi;

/// Comparison type to use for matching with the variable value.
enum Operator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  any("Any"),
  iPMatch("IPMatch"),
  geoMatch("GeoMatch"),
  equal("Equal"),
  contains("Contains"),
  lessThan("LessThan"),
  greaterThan("GreaterThan"),
  lessThanOrEqual("LessThanOrEqual"),
  greaterThanOrEqual("GreaterThanOrEqual"),
  beginsWith("BeginsWith"),
  endsWith("EndsWith"),
  regEx("RegEx"),
  serviceTagMatch("ServiceTagMatch"),
  asnMatch("AsnMatch"),
  clientFingerprint("ClientFingerprint");

  static Operator fromValue(String value) => switch (value) {
    "Any" => .any,
    "IPMatch" => .iPMatch,
    "GeoMatch" => .geoMatch,
    "Equal" => .equal,
    "Contains" => .contains,
    "LessThan" => .lessThan,
    "GreaterThan" => .greaterThan,
    "LessThanOrEqual" => .lessThanOrEqual,
    "GreaterThanOrEqual" => .greaterThanOrEqual,
    "BeginsWith" => .beginsWith,
    "EndsWith" => .endsWith,
    "RegEx" => .regEx,
    "ServiceTagMatch" => .serviceTagMatch,
    "AsnMatch" => .asnMatch,
    "ClientFingerprint" => .clientFingerprint,
    _ => throw ArgumentError('Unknown Operator value: $value'),
  };
}
