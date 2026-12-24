// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_deidentify_config.dart';

/// {@template pulumi_dlp_v2_organizations_deidentify_template_args_doc}
/// The set of arguments for OrganizationsDeidentifyTemplate.
/// {@endtemplate}
/// {@macro pulumi_dlp_v2_organizations_deidentify_template_args_doc}
class const OrganizationsDeidentifyTemplateArgs({
  /// The core content of the template.
  final pulumi.Input<GooglePrivacyDlpV2DeidentifyConfig?>? deidentifyConfig,

  /// Short description (max 256 chars).
  final pulumi.Input<String?>? description,

  /// Display name (max 256 chars).
  final pulumi.Input<String?>? displayName,

  /// Deprecated. This field has no effect.
  final pulumi.Input<String?>? location,
  required final pulumi.Input<String> organizationId,

  /// The template id can contain uppercase and lowercase letters, numbers, and hyphens; that is, it must match the regular expression: `[a-zA-Z\d-_]+`. The maximum length is 100 characters. Can be empty to allow the system to generate one.
  final pulumi.Input<String?>? templateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deidentifyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2DeidentifyConfig,
            Map<String, dynamic>
          >(deidentifyConfig, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'location': ?location,
      'organizationId': organizationId,
      'templateId': ?templateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deidentifyConfig: pulumi.decodeOptionalObjectInput(
        map['deidentifyConfig'],
        GooglePrivacyDlpV2DeidentifyConfig.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      templateId: pulumi.decodeOptionalInput(
        map['templateId'],
        pulumi.decodeString,
      ),
    );
  }
}
