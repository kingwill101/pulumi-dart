// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CaseTagDefinition resources.
class const CaseTagDefinitionState({
  /// When checked, the tag will be assigned as the title of the case if it meets the conditions.
  final pulumi.Input<bool?>? canBeCaseTitle,

  /// The unique identifier of the CaseTagDefinition.
  final pulumi.Input<String?>? caseTagDefinitionId,

  /// The type of comparison to be used when comparing the value to the case.
  /// Possible values are: `EXACT`, `START_WITH`, `CONTAIN`, `ENDS_WITH`.
  final pulumi.Input<String?>? comparisonType,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// This is the name of the tag that will be applied to the case.
  final pulumi.Input<String?>? displayName,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? instance,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// The criteria to match the case against.
  /// Possible values are: `BY_VENDOR`, `BY_PRODUCT`, `BY_RULE_GENERATOR`, `BY_ENTITY_PROPERTY_NAME`, `DATA_DRIVEN`, `SYSTEM`.
  final pulumi.Input<String?>? matchCriteria,

  /// Identifier. The unique name(ID) of the CaseTagDefinition.
  /// Format:
  /// projects/{project}/locations/{location}/instances/{instance}/caseTagDefinitions/{case_tag_definition_id}
  final pulumi.Input<String?>? name,

  /// Note that Google Security Operations merges priority with other alerts and
  /// entities and events so that the priority here is not absolute.
  final pulumi.Input<int?>? priority,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Specific Entity property name to search in case.
  /// This is relevant only when a SearchIn of type BY_ENTITY_PROPERTY_NAME was chosen.
  final pulumi.Input<String?>? propertyName,

  /// Specific value to search in case - in addition to SearchIn property.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canBeCaseTitle': ?canBeCaseTitle,
      'caseTagDefinitionId': ?caseTagDefinitionId,
      'comparisonType': ?comparisonType,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'instance': ?instance,
      'location': ?location,
      'matchCriteria': ?matchCriteria,
      'name': ?name,
      'priority': ?priority,
      'project': ?project,
      'propertyName': ?propertyName,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canBeCaseTitle: pulumi.decodeOptionalInput(
        map['canBeCaseTitle'],
        pulumi.decodeBool,
      ),
      caseTagDefinitionId: pulumi.decodeOptionalInput(
        map['caseTagDefinitionId'],
        pulumi.decodeString,
      ),
      comparisonType: pulumi.decodeOptionalInput(
        map['comparisonType'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      matchCriteria: pulumi.decodeOptionalInput(
        map['matchCriteria'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      propertyName: pulumi.decodeOptionalInput(
        map['propertyName'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
