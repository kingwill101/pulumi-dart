import 'package:pulumi/pulumi.dart' as pulumi;

/// Property ruleOrder
enum StatefulRuleOptionsRuleOrder(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dEFAULTACTIONORDER("DEFAULT_ACTION_ORDER"),
  sTRICTORDER("STRICT_ORDER");

  static StatefulRuleOptionsRuleOrder fromValue(String value) =>
      switch (value) {
        "DEFAULT_ACTION_ORDER" => .dEFAULTACTIONORDER,
        "STRICT_ORDER" => .sTRICTORDER,
        _ => throw ArgumentError(
          'Unknown StatefulRuleOptionsRuleOrder value: $value',
        ),
      };
}
