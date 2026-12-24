// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDeployment.
class const GetDeploymentResult({
  /// Text briefly describing how to access the endpoint. Changes to this value will not affect the revision.
  final String? accessGuidance,

  /// Annotations attach non-identifying metadata to resources. Annotation keys and values are less restricted than those of labels, but should be generally used for small values of broad interest. Larger, topic- specific metadata should be stored in Artifacts.
  final Map<String, String>? annotations,

  /// The full resource name (including revision ID) of the spec of the API being served by the deployment. Changes to this value will update the revision. Format: `projects/{project}/locations/{location}/apis/{api}/versions/{version}/specs/{spec@revision}`
  final String? apiSpecRevision,

  /// Creation timestamp; when the deployment resource was created.
  final String? createTime,

  /// A detailed description.
  final String? description,

  /// Human-meaningful name.
  final String? displayName,

  /// The address where the deployment is serving. Changes to this value will update the revision.
  final String? endpointUri,

  /// The address of the external channel of the API (e.g., the Developer Portal). Changes to this value will not affect the revision.
  final String? externalChannelUri,

  /// Text briefly identifying the intended audience of the API. Changes to this value will not affect the revision.
  final String? intendedAudience,

  /// Labels attach identifying metadata to resources. Identifying metadata can be used to filter list operations. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. No more than 64 user labels can be associated with one resource (System labels are excluded). See https://goo.gl/xmQnxf for more information and examples of labels. System reserved label keys are prefixed with `apigeeregistry.googleapis.com/` and cannot be changed.
  final Map<String, String>? labels,

  /// Resource name.
  final String? name,

  /// Revision creation timestamp; when the represented revision was created.
  final String? revisionCreateTime,

  /// Immutable. The revision ID of the deployment. A new revision is committed whenever the deployment contents are changed. The format is an 8-character hexadecimal string.
  final String? revisionId,

  /// Last update timestamp: when the represented revision was last modified.
  final String? revisionUpdateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessGuidance': ?accessGuidance,
      'annotations': ?annotations,
      'apiSpecRevision': ?apiSpecRevision,
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'endpointUri': ?endpointUri,
      'externalChannelUri': ?externalChannelUri,
      'intendedAudience': ?intendedAudience,
      'labels': ?labels,
      'name': ?name,
      'revisionCreateTime': ?revisionCreateTime,
      'revisionId': ?revisionId,
      'revisionUpdateTime': ?revisionUpdateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessGuidance: pulumi.decodeOptional(
        map['accessGuidance'],
        pulumi.decodeString,
      ),
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      apiSpecRevision: pulumi.decodeOptional(
        map['apiSpecRevision'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      endpointUri: pulumi.decodeOptional(
        map['endpointUri'],
        pulumi.decodeString,
      ),
      externalChannelUri: pulumi.decodeOptional(
        map['externalChannelUri'],
        pulumi.decodeString,
      ),
      intendedAudience: pulumi.decodeOptional(
        map['intendedAudience'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      revisionCreateTime: pulumi.decodeOptional(
        map['revisionCreateTime'],
        pulumi.decodeString,
      ),
      revisionId: pulumi.decodeOptional(map['revisionId'], pulumi.decodeString),
      revisionUpdateTime: pulumi.decodeOptional(
        map['revisionUpdateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
