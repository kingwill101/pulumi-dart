// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_action_response.dart';
import 'google_privacy_dlp_v2_inspect_config_response.dart';
import 'google_privacy_dlp_v2_storage_config_response.dart';

/// Controls what and how to inspect for findings.
class const GooglePrivacyDlpV2InspectJobConfigResponse({
  /// Actions to execute at the completion of the job.
  required final pulumi.Input<List<GooglePrivacyDlpV2ActionResponse>> actions,

  /// How and what to scan for.
  required final pulumi.Input<GooglePrivacyDlpV2InspectConfigResponse>
  inspectConfig,

  /// If provided, will be used as the default for all values in InspectConfig. `inspect_config` will be merged into the values persisted as part of the template.
  required final pulumi.Input<String> inspectTemplateName,

  /// The data to scan.
  required final pulumi.Input<GooglePrivacyDlpV2StorageConfigResponse>
  storageConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2ActionResponse>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2ActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inspectConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2InspectConfigResponse,
            Map<String, dynamic>
          >(inspectConfig, (value) => value.toMap()),
      'inspectTemplateName': inspectTemplateName,
      'storageConfig':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2StorageConfigResponse,
            Map<String, dynamic>
          >(storageConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2ActionResponse.fromMap,
        ),
      ),
      inspectConfig: pulumi.decodeObjectInput(
        map['inspectConfig'],
        GooglePrivacyDlpV2InspectConfigResponse.fromMap,
      ),
      inspectTemplateName: pulumi.decodeInput(
        map['inspectTemplateName'],
        pulumi.decodeString,
      ),
      storageConfig: pulumi.decodeObjectInput(
        map['storageConfig'],
        GooglePrivacyDlpV2StorageConfigResponse.fromMap,
      ),
    );
  }
}
