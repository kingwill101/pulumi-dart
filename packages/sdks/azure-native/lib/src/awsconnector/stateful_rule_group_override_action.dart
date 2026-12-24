import 'package:pulumi/pulumi.dart' as pulumi;

/// Property action
enum StatefulRuleGroupOverrideAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dROPTOALERT("DROP_TO_ALERT");

  static StatefulRuleGroupOverrideAction fromValue(String value) =>
      switch (value) {
        "DROP_TO_ALERT" => .dROPTOALERT,
        _ => throw ArgumentError(
          'Unknown StatefulRuleGroupOverrideAction value: $value',
        ),
      };
}
