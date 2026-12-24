// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAlertRuleTemplateNrtTemplate({
  /// The description of this Sentinel Scheduled Alert Rule Template.
  required final pulumi.Input<String> description,

  /// The query of this Sentinel Scheduled Alert Rule Template.
  required final pulumi.Input<String> query,

  /// The alert severity of this Sentinel Scheduled Alert Rule Template.
  required final pulumi.Input<String> severity,

  /// A list of categories of attacks by which to classify the rule.
  required final pulumi.Input<List<String>> tactics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'query': query,
      'severity': severity,
      'tactics': tactics,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      tactics: pulumi.decodeInput(
        map['tactics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
