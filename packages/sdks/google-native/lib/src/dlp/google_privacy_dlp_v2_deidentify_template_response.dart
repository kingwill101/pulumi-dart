// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_deidentify_config_response.dart';

/// DeidentifyTemplates contains instructions on how to de-identify content. See https://cloud.google.com/dlp/docs/concepts-templates to learn more.
class const GooglePrivacyDlpV2DeidentifyTemplateResponse({
  /// The creation timestamp of an inspectTemplate.
  required final pulumi.Input<String> createTime,

  /// The core content of the template.
  required final pulumi.Input<GooglePrivacyDlpV2DeidentifyConfigResponse>
  deidentifyConfig,

  /// Short description (max 256 chars).
  required final pulumi.Input<String> description,

  /// Display name (max 256 chars).
  required final pulumi.Input<String> displayName,

  /// The template name. The template will have one of the following formats: `projects/PROJECT_ID/deidentifyTemplates/TEMPLATE_ID` OR `organizations/ORGANIZATION_ID/deidentifyTemplates/TEMPLATE_ID`
  required final pulumi.Input<String> name,

  /// The last update timestamp of an inspectTemplate.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'deidentifyConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DeidentifyConfigResponse,
            Map<String, dynamic>
          >(deidentifyConfig, (value) => value.toMap()),
      'description': description,
      'displayName': displayName,
      'name': name,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      deidentifyConfig: pulumi.decodeObjectInput(
        map['deidentifyConfig'],
        GooglePrivacyDlpV2DeidentifyConfigResponse.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
