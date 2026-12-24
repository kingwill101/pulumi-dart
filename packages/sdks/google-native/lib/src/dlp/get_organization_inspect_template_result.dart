// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_inspect_config_response.dart';

/// Result data returned by getOrganizationInspectTemplate.
class const GetOrganizationInspectTemplateResult({
  /// The creation timestamp of an inspectTemplate.
  final String? createTime,

  /// Short description (max 256 chars).
  final String? description,

  /// Display name (max 256 chars).
  final String? displayName,

  /// The core content of the template. Configuration of the scanning process.
  final GooglePrivacyDlpV2InspectConfigResponse? inspectConfig,

  /// The template name. The template will have one of the following formats: `projects/PROJECT_ID/inspectTemplates/TEMPLATE_ID` OR `organizations/ORGANIZATION_ID/inspectTemplates/TEMPLATE_ID`;
  final String? name,

  /// The last update timestamp of an inspectTemplate.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'inspectConfig': ?inspectConfig?.toMap(),
      'name': ?name,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      inspectConfig: pulumi.decodeNullableObject(
        map['inspectConfig'],
        GooglePrivacyDlpV2InspectConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
