// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SubscriptionTemplateDeployment resources.
class const SubscriptionTemplateDeploymentState({
  /// The Debug Level which should be used for this Subscription Template Deployment. Possible values are `none`, `requestContent`, `responseContent` and `requestContent, responseContent`.
  final pulumi.Input<String?>? debugLevel,

  /// The Azure Region where the Subscription Template Deployment should exist. Changing this forces a new Subscription Template Deployment to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Subscription Template Deployment. Changing this forces a new Subscription Template Deployment to be created.
  final pulumi.Input<String?>? name,

  /// The JSON Content of the Outputs of the ARM Template Deployment.
  final pulumi.Input<String?>? outputContent,

  /// The contents of the ARM Template parameters file - containing a JSON list of parameters.
  final pulumi.Input<String?>? parametersContent,

  /// A mapping of tags which should be assigned to the Subscription Template Deployment.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The contents of the ARM Template which should be deployed into this Subscription.
  final pulumi.Input<String?>? templateContent,

  /// The ID of the Template Spec Version to deploy into the Subscription. Cannot be specified with `templateContent`.
  final pulumi.Input<String?>? templateSpecVersionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'debugLevel': ?debugLevel,
      'location': ?location,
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
