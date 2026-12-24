// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_rule.dart';

/// {@template pulumi_contentwarehouse_v1_rule_set_args_doc}
/// The set of arguments for RuleSet.
/// {@endtemplate}
/// {@macro pulumi_contentwarehouse_v1_rule_set_args_doc}
class const RuleSetArgs({
  /// Short description of the rule-set.
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? location,

  /// The resource name of the rule set. Managed internally. Format: projects/{project_number}/locations/{location}/ruleSet/{rule_set_id}. The name is ignored when creating a rule set.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// List of rules given by the customer.
  final pulumi.Input<List<GoogleCloudContentwarehouseV1Rule>?>? rules,

  /// Source of the rules i.e., customer name.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudContentwarehouseV1Rule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContentwarehouseV1Rule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContentwarehouseV1Rule.fromMap,
        ),
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
