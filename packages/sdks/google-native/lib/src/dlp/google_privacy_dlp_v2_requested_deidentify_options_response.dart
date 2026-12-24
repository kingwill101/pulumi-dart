// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_deidentify_template_response.dart';

/// De-identification options.
class const GooglePrivacyDlpV2RequestedDeidentifyOptionsResponse({
  /// Snapshot of the state of the `DeidentifyTemplate` from the Deidentify action at the time this job was run.
  required final pulumi.Input<GooglePrivacyDlpV2DeidentifyTemplateResponse>
  snapshotDeidentifyTemplate,

  /// Snapshot of the state of the image transformation `DeidentifyTemplate` from the `Deidentify` action at the time this job was run.
  required final pulumi.Input<GooglePrivacyDlpV2DeidentifyTemplateResponse>
  snapshotImageRedactTemplate,

  /// Snapshot of the state of the structured `DeidentifyTemplate` from the `Deidentify` action at the time this job was run.
  required final pulumi.Input<GooglePrivacyDlpV2DeidentifyTemplateResponse>
  snapshotStructuredDeidentifyTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'snapshotDeidentifyTemplate':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DeidentifyTemplateResponse,
            Map<String, dynamic>
          >(snapshotDeidentifyTemplate, (value) => value.toMap()),
      'snapshotImageRedactTemplate':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DeidentifyTemplateResponse,
            Map<String, dynamic>
          >(snapshotImageRedactTemplate, (value) => value.toMap()),
      'snapshotStructuredDeidentifyTemplate':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DeidentifyTemplateResponse,
            Map<String, dynamic>
          >(snapshotStructuredDeidentifyTemplate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      snapshotDeidentifyTemplate: pulumi.decodeObjectInput(
        map['snapshotDeidentifyTemplate'],
        GooglePrivacyDlpV2DeidentifyTemplateResponse.fromMap,
      ),
      snapshotImageRedactTemplate: pulumi.decodeObjectInput(
        map['snapshotImageRedactTemplate'],
        GooglePrivacyDlpV2DeidentifyTemplateResponse.fromMap,
      ),
      snapshotStructuredDeidentifyTemplate: pulumi.decodeObjectInput(
        map['snapshotStructuredDeidentifyTemplate'],
        GooglePrivacyDlpV2DeidentifyTemplateResponse.fromMap,
      ),
    );
  }
}
