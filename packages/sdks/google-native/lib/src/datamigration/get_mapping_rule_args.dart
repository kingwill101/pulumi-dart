// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datamigration_v1_get_mapping_rule_args_doc}
/// Arguments for getMappingRule.
/// {@endtemplate}
/// {@macro pulumi_datamigration_v1_get_mapping_rule_args_doc}
class const GetMappingRuleArgs({
  required final pulumi.Input<String> conversionWorkspaceId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> mappingRuleId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversionWorkspaceId': conversionWorkspaceId,
      'location': location,
      'mappingRuleId': mappingRuleId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversionWorkspaceId: pulumi.decodeInput(
        map['conversionWorkspaceId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      mappingRuleId: pulumi.decodeInput(
        map['mappingRuleId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
