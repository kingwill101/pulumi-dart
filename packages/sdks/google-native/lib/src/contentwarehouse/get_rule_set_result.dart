// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_rule_response.dart';

/// Result data returned by getRuleSet.
class const GetRuleSetResult({
  /// Short description of the rule-set.
  final String? description,

  /// The resource name of the rule set. Managed internally. Format: projects/{project_number}/locations/{location}/ruleSet/{rule_set_id}. The name is ignored when creating a rule set.
  final String? name,

  /// List of rules given by the customer.
  final List<GoogleCloudContentwarehouseV1RuleResponse>? rules,

  /// Source of the rules i.e., customer name.
  final String? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudContentwarehouseV1RuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContentwarehouseV1RuleResponse.fromMap,
        ),
      ),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
    );
  }
}
