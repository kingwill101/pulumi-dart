// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigeeregistry_v1_deployment_args_doc}
/// The set of arguments for Deployment.
/// {@endtemplate}
/// {@macro pulumi_apigeeregistry_v1_deployment_args_doc}
class const DeploymentArgs({
  /// Text briefly describing how to access the endpoint. Changes to this value will not affect the revision.
  final pulumi.Input<String?>? accessGuidance,

  /// Annotations attach non-identifying metadata to resources. Annotation keys and values are less restricted than those of labels, but should be generally used for small values of broad interest. Larger, topic- specific metadata should be stored in Artifacts.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Required. The ID to use for the deployment, which will become the final component of the deployment's resource name. This value should be 4-63 characters, and valid characters are /a-z-/. Following AIP-162, IDs must not have the form of a UUID.
  required final pulumi.Input<String> apiDeploymentId,
  required final pulumi.Input<String> apiId,

  /// The full resource name (including revision ID) of the spec of the API being served by the deployment. Changes to this value will update the revision. Format: `projects/{project}/locations/{location}/apis/{api}/versions/{version}/specs/{spec@revision}`
  final pulumi.Input<String?>? apiSpecRevision,

  /// A detailed description.
  final pulumi.Input<String?>? description,

  /// Human-meaningful name.
  final pulumi.Input<String?>? displayName,

  /// The address where the deployment is serving. Changes to this value will update the revision.
  final pulumi.Input<String?>? endpointUri,

  /// The address of the external channel of the API (e.g., the Developer Portal). Changes to this value will not affect the revision.
  final pulumi.Input<String?>? externalChannelUri,

  /// Text briefly identifying the intended audience of the API. Changes to this value will not affect the revision.
  final pulumi.Input<String?>? intendedAudience,

  /// Labels attach identifying metadata to resources. Identifying metadata can be used to filter list operations. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. No more than 64 user labels can be associated with one resource (System labels are excluded). See https://goo.gl/xmQnxf for more information and examples of labels. System reserved label keys are prefixed with `apigeeregistry.googleapis.com/` and cannot be changed.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Resource name.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessGuidance': ?accessGuidance,
      'annotations': ?annotations,
      'apiDeploymentId': apiDeploymentId,
      'apiId': apiId,
      'apiSpecRevision': ?apiSpecRevision,
      'description': ?description,
      'displayName': ?displayName,
      'endpointUri': ?endpointUri,
      'externalChannelUri': ?externalChannelUri,
      'intendedAudience': ?intendedAudience,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessGuidance: pulumi.decodeOptionalInput(
        map['accessGuidance'],
        pulumi.decodeString,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      apiDeploymentId: pulumi.decodeInput(
        map['apiDeploymentId'],
        pulumi.decodeString,
      ),
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      apiSpecRevision: pulumi.decodeOptionalInput(
        map['apiSpecRevision'],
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
      endpointUri: pulumi.decodeOptionalInput(
        map['endpointUri'],
        pulumi.decodeString,
      ),
      externalChannelUri: pulumi.decodeOptionalInput(
        map['externalChannelUri'],
        pulumi.decodeString,
      ),
      intendedAudience: pulumi.decodeOptionalInput(
        map['intendedAudience'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
