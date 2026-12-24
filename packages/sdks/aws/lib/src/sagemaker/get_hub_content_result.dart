// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_hub_content_hub_content_dependency.dart';

/// Result data returned by getHubContent.
class const GetHubContentResult({
  /// Date and time the hub content was created.
  final String? creationTime,

  /// Version of the hub content document schema.
  final String? documentSchemaVersion,

  /// Failure reason if importing the hub content failed.
  final String? failureReason,

  /// ARN of the hub that contains the content.
  final String? hubArn,

  /// ARN of the hub content, without the version suffix.
  final String? hubContentArn,

  /// List of hub content dependencies. See `hubContentDependency`.
  final List<GetHubContentHubContentDependency>? hubContentDependencies,

  /// Description of the hub content.
  final String? hubContentDescription,

  /// Display name of the hub content.
  final String? hubContentDisplayName,

  /// JSON hub content document, including details such as the hosting image and artifact URIs.
  final String? hubContentDocument,

  /// Markdown content of the hub content.
  final String? hubContentMarkdown,
  final String? hubContentName,

  /// List of searchable keywords for the hub content.
  final List<String>? hubContentSearchKeywords,

  /// Status of the hub content.
  final String? hubContentStatus,
  final String? hubContentType,
  final String? hubContentVersion,
  final String? hubName,

  /// Date and time the hub content was last modified.
  final String? lastModifiedTime,

  /// Minimum version of the referenced public hub content, for `ModelReference` hub content.
  final String? referenceMinVersion,
  final String? region,

  /// ARN of the referenced public hub content, without the version suffix, for `ModelReference` hub content.
  final String? sagemakerPublicHubContentArn,

  /// Support status of the hub content.
  final String? supportStatus,

  /// ARN of the hub content, including the version suffix.
  final String? versionedHubContentArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTime': ?creationTime,
      'documentSchemaVersion': ?documentSchemaVersion,
      'failureReason': ?failureReason,
      'hubArn': ?hubArn,
      'hubContentArn': ?hubContentArn,
      'hubContentDependencies': ?switch (hubContentDependencies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetHubContentHubContentDependency,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'hubContentDescription': ?hubContentDescription,
      'hubContentDisplayName': ?hubContentDisplayName,
      'hubContentDocument': ?hubContentDocument,
      'hubContentMarkdown': ?hubContentMarkdown,
      'hubContentName': ?hubContentName,
      'hubContentSearchKeywords': ?hubContentSearchKeywords,
      'hubContentStatus': ?hubContentStatus,
      'hubContentType': ?hubContentType,
      'hubContentVersion': ?hubContentVersion,
      'hubName': ?hubName,
      'lastModifiedTime': ?lastModifiedTime,
      'referenceMinVersion': ?referenceMinVersion,
      'region': ?region,
      'sagemakerPublicHubContentArn': ?sagemakerPublicHubContentArn,
      'supportStatus': ?supportStatus,
      'versionedHubContentArn': ?versionedHubContentArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      documentSchemaVersion: pulumi.decodeOptional(
        map['documentSchemaVersion'],
        pulumi.decodeString,
      ),
      failureReason: pulumi.decodeOptional(
        map['failureReason'],
        pulumi.decodeString,
      ),
      hubArn: pulumi.decodeOptional(map['hubArn'], pulumi.decodeString),
      hubContentArn: pulumi.decodeOptional(
        map['hubContentArn'],
        pulumi.decodeString,
      ),
      hubContentDependencies: pulumi.decodeOptional(
        map['hubContentDependencies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetHubContentHubContentDependency.fromMap,
        ),
      ),
      hubContentDescription: pulumi.decodeOptional(
        map['hubContentDescription'],
        pulumi.decodeString,
      ),
      hubContentDisplayName: pulumi.decodeOptional(
        map['hubContentDisplayName'],
        pulumi.decodeString,
      ),
      hubContentDocument: pulumi.decodeOptional(
        map['hubContentDocument'],
        pulumi.decodeString,
      ),
      hubContentMarkdown: pulumi.decodeOptional(
        map['hubContentMarkdown'],
        pulumi.decodeString,
      ),
      hubContentName: pulumi.decodeOptional(
        map['hubContentName'],
        pulumi.decodeString,
      ),
      hubContentSearchKeywords: pulumi.decodeOptional(
        map['hubContentSearchKeywords'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hubContentStatus: pulumi.decodeOptional(
        map['hubContentStatus'],
        pulumi.decodeString,
      ),
      hubContentType: pulumi.decodeOptional(
        map['hubContentType'],
        pulumi.decodeString,
      ),
      hubContentVersion: pulumi.decodeOptional(
        map['hubContentVersion'],
        pulumi.decodeString,
      ),
      hubName: pulumi.decodeOptional(map['hubName'], pulumi.decodeString),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      referenceMinVersion: pulumi.decodeOptional(
        map['referenceMinVersion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      sagemakerPublicHubContentArn: pulumi.decodeOptional(
        map['sagemakerPublicHubContentArn'],
        pulumi.decodeString,
      ),
      supportStatus: pulumi.decodeOptional(
        map['supportStatus'],
        pulumi.decodeString,
      ),
      versionedHubContentArn: pulumi.decodeOptional(
        map['versionedHubContentArn'],
        pulumi.decodeString,
      ),
    );
  }
}
