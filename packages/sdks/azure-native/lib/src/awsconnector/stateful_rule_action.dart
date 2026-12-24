import 'package:pulumi/pulumi.dart' as pulumi;

/// Property action
enum StatefulRuleAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aLERT("ALERT"),
  dROP("DROP"),
  pASS("PASS"),
  rEJECT("REJECT");

  static StatefulRuleAction fromValue(String value) => switch (value) {
    "ALERT" => .aLERT,
    "DROP" => .dROP,
    "PASS" => .pASS,
    "REJECT" => .rEJECT,
    _ => throw ArgumentError('Unknown StatefulRuleAction value: $value'),
  };
}
