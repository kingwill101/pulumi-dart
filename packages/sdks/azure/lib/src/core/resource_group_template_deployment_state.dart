// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ResourceGroupTemplateDeployment resources.
class const ResourceGroupTemplateDeploymentState({
  /// The Debug Level which should be used for this Resource Group Template Deployment. Possible values are `none`, `requestContent`, `responseContent` and `requestContent, responseContent`.
  final pulumi.Input<String?>? debugLevel,

  /// The Deployment Mode for this Resource Group Template Deployment. Possible values are `Complete` (where resources in the Resource Group not specified in the ARM Template will be destroyed) and `Incremental` (where resources are additive only).
  ///
  /// &gt; **Note:** If `deploymentMode` is set to `Complete` then resources within this Resource Group which are not defined in the ARM Template will be deleted.
  final pulumi.Input<String?>? deploymentMode,

  /// The name which should be used for this Resource Group Template Deployment. Changing this forces a new Resource Group Template Deployment to be created.
  final pulumi.Input<String?>? name,

  /// The JSON Content of the Outputs of the ARM Template Deployment.
  final pulumi.Input<String?>? outputContent,

  /// The contents of the ARM Template parameters file - containing a JSON list of parameters.
  ///
  /// &gt; An example of how to pass variables into an ARM Template can be seen in the example.
  final pulumi.Input<String?>? parametersContent,

  /// The name of the Resource Group where the Resource Group Template Deployment should exist. Changing this forces a new Resource Group Template Deployment to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags which should be assigned to the Resource Group Template Deployment.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The contents of the ARM Template which should be deployed into this Resource Group. Cannot be specified with `templateSpecVersionId`.
  final pulumi.Input<String?>? templateContent,

  /// The ID of the Template Spec Version to deploy. Cannot be specified with `templateContent`.
  final pulumi.Input<String?>? templateSpecVersionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'debugLevel': ?debugLevel,
      'deploymentMode': ?deploymentMode,
      'name': ?name,
      'outputContent': ?outputContent,
      'parametersContent': ?parametersContent,
      'resourceGroupName': ?resourceGroupName,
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
      deploymentMode: pulumi.decodeOptionalInput(
        map['deploymentMode'],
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
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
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
