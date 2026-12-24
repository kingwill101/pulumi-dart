// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupRuleGroupRulesSourceStatefulRuleRuleOption({
  /// Keyword defined by open source detection systems like Snort or Suricata for stateful rule inspection. See [Snort General Rule Options](http://manual-snort-org.s3-website-us-east-1.amazonaws.com/node31.html) or [Suricata Rule Options](https://suricata.readthedocs.io/en/suricata-5.0.1/rules/intro.html#rule-options) for more details.
  required final pulumi.Input<String> keyword,

  /// Set of strings for additional settings to use in stateful rule inspection.
  final pulumi.Input<List<String>?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyword': keyword, 'settings': ?settings};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyword: pulumi.decodeInput(map['keyword'], pulumi.decodeString),
      settings: pulumi.decodeOptionalInput(
        map['settings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
