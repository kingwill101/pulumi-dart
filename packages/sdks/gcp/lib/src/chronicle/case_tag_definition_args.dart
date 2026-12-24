// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_chronicle_case_tag_definition_case_tag_definition_args_doc}
/// The set of arguments for CaseTagDefinition.
/// {@endtemplate}
/// {@macro pulumi_chronicle_case_tag_definition_case_tag_definition_args_doc}
class const CaseTagDefinitionArgs({
  /// When checked, the tag will be assigned as the title of the case if it meets the conditions.
  required final pulumi.Input<bool> canBeCaseTitle,

  /// The type of comparison to be used when comparing the value to the case.
  /// Possible values are: `EXACT`, `START_WITH`, `CONTAIN`, `ENDS_WITH`.
  required final pulumi.Input<String> comparisonType,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// This is the name of the tag that will be applied to the case.
  required final pulumi.Input<String> displayName,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> instance,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The criteria to match the case against.
  /// Possible values are: `BY_VENDOR`, `BY_PRODUCT`, `BY_RULE_GENERATOR`, `BY_ENTITY_PROPERTY_NAME`, `DATA_DRIVEN`, `SYSTEM`.
  required final pulumi.Input<String> matchCriteria,

  /// Note that Google Security Operations merges priority with other alerts and
  /// entities and events so that the priority here is not absolute.
  required final pulumi.Input<int> priority,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Specific Entity property name to search in case.
  /// This is relevant only when a SearchIn of type BY_ENTITY_PROPERTY_NAME was chosen.
  final pulumi.Input<String?>? propertyName,

  /// Specific value to search in case - in addition to SearchIn property.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canBeCaseTitle': canBeCaseTitle,
      'comparisonType': comparisonType,
      'deletionPolicy': ?deletionPolicy,
      'displayName': displayName,
      'instance': instance,
      'location': location,
      'matchCriteria': matchCriteria,
      'priority': priority,
      'project': ?project,
      'propertyName': ?propertyName,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canBeCaseTitle: pulumi.decodeInput(
        map['canBeCaseTitle'],
        pulumi.decodeBool,
      ),
      comparisonType: pulumi.decodeInput(
        map['comparisonType'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      matchCriteria: pulumi.decodeInput(
        map['matchCriteria'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      propertyName: pulumi.decodeOptionalInput(
        map['propertyName'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
