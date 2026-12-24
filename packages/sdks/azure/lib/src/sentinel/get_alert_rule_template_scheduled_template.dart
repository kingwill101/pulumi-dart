// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAlertRuleTemplateScheduledTemplate({
  /// The description of this Sentinel Scheduled Alert Rule Template.
  required final pulumi.Input<String> description,

  /// The query of this Sentinel Scheduled Alert Rule Template.
  required final pulumi.Input<String> query,

  /// The ISO 8601 timespan duration between two consecutive queries.
  required final pulumi.Input<String> queryFrequency,

  /// The ISO 8601 timespan duration, which determine the time period of the data covered by the query.
  required final pulumi.Input<String> queryPeriod,

  /// The alert severity of this Sentinel Scheduled Alert Rule Template.
  required final pulumi.Input<String> severity,

  /// A list of categories of attacks by which to classify the rule.
  required final pulumi.Input<List<String>> tactics,

  /// The alert trigger operator, combined with `triggerThreshold`, setting alert threshold of this Sentinel Scheduled Alert Rule Template.
  required final pulumi.Input<String> triggerOperator,

  /// The baseline number of query results generated, combined with `triggerOperator`, setting alert threshold of this Sentinel Scheduled Alert Rule Template.
  required final pulumi.Input<int> triggerThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'query': query,
      'queryFrequency': queryFrequency,
      'queryPeriod': queryPeriod,
      'severity': severity,
      'tactics': tactics,
      'triggerOperator': triggerOperator,
      'triggerThreshold': triggerThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      queryFrequency: pulumi.decodeInput(
        map['queryFrequency'],
        pulumi.decodeString,
      ),
      queryPeriod: pulumi.decodeInput(map['queryPeriod'], pulumi.decodeString),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      tactics: pulumi.decodeInput(
        map['tactics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      triggerOperator: pulumi.decodeInput(
        map['triggerOperator'],
        pulumi.decodeString,
      ),
      triggerThreshold: pulumi.decodeInput(
        map['triggerThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
