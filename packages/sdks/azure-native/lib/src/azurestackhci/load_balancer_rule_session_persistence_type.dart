import 'package:pulumi/pulumi.dart' as pulumi;

/// SessionPersistence: Default (5-tuple), SourceIP(2-tuple), sourceIPProtocol(3-tuple)
enum LoadBalancerRuleSessionPersistenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  sourceIP("SourceIP"),
  sourceIPProtocol("SourceIPProtocol");

  static LoadBalancerRuleSessionPersistenceType fromValue(String value) =>
      switch (value) {
        "Default" => .default_,
        "SourceIP" => .sourceIP,
        "SourceIPProtocol" => .sourceIPProtocol,
        _ => throw ArgumentError(
          'Unknown LoadBalancerRuleSessionPersistenceType value: $value',
        ),
      };
}
