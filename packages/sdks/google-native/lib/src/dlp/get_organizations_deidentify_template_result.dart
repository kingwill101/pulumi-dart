// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_deidentify_config_response.dart';

/// Result data returned by getOrganizationsDeidentifyTemplate.
class const GetOrganizationsDeidentifyTemplateResult({
  /// The creation timestamp of an inspectTemplate.
  final String? createTime,

  /// The core content of the template.
  final GooglePrivacyDlpV2DeidentifyConfigResponse? deidentifyConfig,

  /// Short description (max 256 chars).
  final String? description,

  /// Display name (max 256 chars).
  final String? displayName,

  /// The template name. The template will have one of the following formats: `projects/PROJECT_ID/deidentifyTemplates/TEMPLATE_ID` OR `organizations/ORGANIZATION_ID/deidentifyTemplates/TEMPLATE_ID`
  final String? name,

  /// The last update timestamp of an inspectTemplate.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deidentifyConfig': ?deidentifyConfig?.toMap(),
      'description': ?description,
      'displayName': ?displayName,
      'name': ?name,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deidentifyConfig: pulumi.decodeNullableObject(
        map['deidentifyConfig'],
        GooglePrivacyDlpV2DeidentifyConfigResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
