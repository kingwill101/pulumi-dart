// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GroupTemplateDeployment resources.
class const GroupTemplateDeploymentState({
  /// The Debug Level which should be used for this Resource Group Template Deployment. Possible values are `none`, `requestContent`, `responseContent` and `requestContent, responseContent`.
  final pulumi.Input<String?>? debugLevel,

  /// The Azure Region where the Template should exist. Changing this forces a new Template to be created.
  final pulumi.Input<String?>? location,

  /// The ID of the Management Group to apply the Deployment Template to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? managementGroupId,

  /// The name which should be used for this Template Deployment. Changing this forces a new Template Deployment to be created.
  final pulumi.Input<String?>? name,

  /// The JSON Content of the Outputs of the ARM Template Deployment.
  final pulumi.Input<String?>? outputContent,

  /// The contents of the ARM Template parameters file - containing a JSON list of parameters.
  final pulumi.Input<String?>? parametersContent,

  /// A mapping of tags which should be assigned to the Template.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The contents of the ARM Template which should be deployed into this Resource Group. Cannot be specified with `templateSpecVersionId`.
  final pulumi.Input<String?>? templateContent,

  /// The ID of the Template Spec Version to deploy. Cannot be specified with `templateContent`.
  final pulumi.Input<String?>? templateSpecVersionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'debugLevel': ?debugLevel,
      'location': ?location,
      'managementGroupId': ?managementGroupId,
      'name': ?name,
      'outputContent': ?outputContent,
      'parametersContent': ?parametersContent,
      'tags': ?tags,
      'templateContent': ?templateContent,
      'templateSpecVersionId': ?templateSpecVersionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      debugLevel: pulumi.decodeOptionalInput(
        map['debugLevel'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managementGroupId: pulumi.decodeOptionalInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputContent: pulumi.decodeOptionalInput(
        map['outputContent'],
        pulumi.decodeString,
      ),
      parametersContent: pulumi.decodeOptionalInput(
        map['parametersContent'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templateContent: pulumi.decodeOptionalInput(
        map['templateContent'],
        pulumi.decodeString,
      ),
      templateSpecVersionId: pulumi.decodeOptionalInput(
        map['templateSpecVersionId'],
        pulumi.decodeString,
      ),
    );
  }
}
