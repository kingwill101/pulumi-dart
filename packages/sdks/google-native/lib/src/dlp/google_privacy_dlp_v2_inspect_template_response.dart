// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_inspect_config_response.dart';

/// The inspectTemplate contains a configuration (set of types of sensitive data to be detected) to be used anywhere you otherwise would normally specify InspectConfig. See https://cloud.google.com/dlp/docs/concepts-templates to learn more.
class const GooglePrivacyDlpV2InspectTemplateResponse({
  /// The creation timestamp of an inspectTemplate.
  required final pulumi.Input<String> createTime,

  /// Short description (max 256 chars).
  required final pulumi.Input<String> description,

  /// Display name (max 256 chars).
  required final pulumi.Input<String> displayName,

  /// The core content of the template. Configuration of the scanning process.
  required final pulumi.Input<GooglePrivacyDlpV2InspectConfigResponse>
  inspectConfig,

  /// The template name. The template will have one of the following formats: `projects/PROJECT_ID/inspectTemplates/TEMPLATE_ID` OR `organizations/ORGANIZATION_ID/inspectTemplates/TEMPLATE_ID`;
  required final pulumi.Input<String> name,

  /// The last update timestamp of an inspectTemplate.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'description': description,
      'displayName': displayName,
      'inspectConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2InspectConfigResponse,
            Map<String, dynamic>
          >(inspectConfig, (value) => value.toMap()),
      'name': name,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      inspectConfig: pulumi.decodeObjectInput(
        map['inspectConfig'],
        GooglePrivacyDlpV2InspectConfigResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
