// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assistant_customer_policy.dart';
import 'assistant_generation_config.dart';

/// Input properties used for looking up and filtering Assistant resources.
class const AssistantState({
  /// The unique id of the assistant.
  final pulumi.Input<String?>? assistantId,

  /// The unique id of the collection.
  final pulumi.Input<String?>? collectionId,

  /// Customer policy for the assistant.
  /// Structure is documented below.
  final pulumi.Input<AssistantCustomerPolicy?>? customerPolicy,

  /// This field controls the default web grounding toggle for end users if
  /// `webGroundingType` is set to `WEB_GROUNDING_TYPE_GOOGLE_SEARCH` or
  /// `WEB_GROUNDING_TYPE_ENTERPRISE_WEB_SEARCH`.
  /// By default, this field is set to false. If `webGroundingType` is
  /// `WEB_GROUNDING_TYPE_GOOGLE_SEARCH` or
  /// `WEB_GROUNDING_TYPE_ENTERPRISE_WEB_SEARCH`, end users will have web
  /// grounding enabled by default on UI. If true, grounding toggle will be
  /// disabled by default on UI. End users can still enable web grounding in
  /// the UI if web grounding is enabled.
  final pulumi.Input<bool?>? defaultWebGroundingToggleOff,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description for additional information. Expected to be shown on the
  /// configuration UI, not to the users of the assistant.
  final pulumi.Input<String?>? description,

  /// The assistant display name.
  /// It must be a UTF-8 encoded string with a length limit of 128 characters.
  final pulumi.Input<String?>? displayName,

  /// The unique id of the engine.
  final pulumi.Input<String?>? engineId,

  /// Configuration for the generation of the assistant response.
  /// Structure is documented below.
  final pulumi.Input<AssistantGenerationConfig?>? generationConfig,

  /// The geographic location where the data store should reside. The value can
  /// only be one of "global", "us" and "eu".
  final pulumi.Input<String?>? location,

  /// Resource name of the assistant.
  /// Format:
  /// `projects/{project}/locations/{location}/collections/{collection}/engines/{engine}/assistants/{assistant}`
  /// It must be a UTF-8 encoded string with a length limit of 1024 characters.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The type of web grounding to use.
  /// The supported values: 'WEB_GROUNDING_TYPE_DISABLED', 'WEB_GROUNDING_TYPE_GOOGLE_SEARCH', 'WEB_GROUNDING_TYPE_ENTERPRISE_WEB_SEARCH'.
  final pulumi.Input<String?>? webGroundingType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assistantId': ?assistantId,
      'collectionId': ?collectionId,
      'customerPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AssistantCustomerPolicy,
            Map<String, dynamic>
          >(customerPolicy, (value) => value.toMap()),
      'defaultWebGroundingToggleOff': ?defaultWebGroundingToggleOff,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'engineId': ?engineId,
      'generationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AssistantGenerationConfig,
            Map<String, dynamic>
          >(generationConfig, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'webGroundingType': ?webGroundingType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assistantId: pulumi.decodeOptionalInput(
        map['assistantId'],
        pulumi.decodeString,
      ),
      collectionId: pulumi.decodeOptionalInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      customerPolicy: pulumi.decodeOptionalObjectInput(
        map['customerPolicy'],
        AssistantCustomerPolicy.fromMap,
      ),
      defaultWebGroundingToggleOff: pulumi.decodeOptionalInput(
        map['defaultWebGroundingToggleOff'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      engineId: pulumi.decodeOptionalInput(
        map['engineId'],
        pulumi.decodeString,
      ),
      generationConfig: pulumi.decodeOptionalObjectInput(
        map['generationConfig'],
        AssistantGenerationConfig.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      webGroundingType: pulumi.decodeOptionalInput(
        map['webGroundingType'],
        pulumi.decodeString,
      ),
    );
  }
}
