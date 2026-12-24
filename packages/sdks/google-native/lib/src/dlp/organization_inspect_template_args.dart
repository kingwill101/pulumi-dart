// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_inspect_config.dart';

/// {@template pulumi_dlp_v2_organization_inspect_template_args_doc}
/// The set of arguments for OrganizationInspectTemplate.
/// {@endtemplate}
/// {@macro pulumi_dlp_v2_organization_inspect_template_args_doc}
class const OrganizationInspectTemplateArgs({
  /// Short description (max 256 chars).
  final pulumi.Input<String?>? description,

  /// Display name (max 256 chars).
  final pulumi.Input<String?>? displayName,

  /// The core content of the template. Configuration of the scanning process.
  final pulumi.Input<GooglePrivacyDlpV2InspectConfig?>? inspectConfig,

  /// Deprecated. This field has no effect.
  final pulumi.Input<String?>? location,
  required final pulumi.Input<String> organizationId,

  /// The template id can contain uppercase and lowercase letters, numbers, and hyphens; that is, it must match the regular expression: `[a-zA-Z\d-_]+`. The maximum length is 100 characters. Can be empty to allow the system to generate one.
  final pulumi.Input<String?>? templateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'inspectConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2InspectConfig,
            Map<String, dynamic>
          >(inspectConfig, (value) => value.toMap()),
      'location': ?location,
      'organizationId': organizationId,
      'templateId': ?templateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      inspectConfig: pulumi.decodeOptionalObjectInput(
        map['inspectConfig'],
        GooglePrivacyDlpV2InspectConfig.fromMap,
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
