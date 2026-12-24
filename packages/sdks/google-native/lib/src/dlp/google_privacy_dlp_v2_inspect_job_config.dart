// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_action.dart';
import 'google_privacy_dlp_v2_inspect_config.dart';
import 'google_privacy_dlp_v2_storage_config.dart';

/// Controls what and how to inspect for findings.
class const GooglePrivacyDlpV2InspectJobConfig({
  /// Actions to execute at the completion of the job.
  final pulumi.Input<List<GooglePrivacyDlpV2Action>?>? actions,

  /// How and what to scan for.
  final pulumi.Input<GooglePrivacyDlpV2InspectConfig?>? inspectConfig,

  /// If provided, will be used as the default for all values in InspectConfig. `inspect_config` will be merged into the values persisted as part of the template.
  final pulumi.Input<String?>? inspectTemplateName,

  /// The data to scan.
  final pulumi.Input<GooglePrivacyDlpV2StorageConfig?>? storageConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GooglePrivacyDlpV2Action>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2Action,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inspectConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2InspectConfig,
            Map<String, dynamic>
          >(inspectConfig, (value) => value.toMap()),
      'inspectTemplateName': ?inspectTemplateName,
      'storageConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2StorageConfig,
            Map<String, dynamic>
          >(storageConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) =>
            pulumi.decodeObjectList(value, GooglePrivacyDlpV2Action.fromMap),
      ),
      inspectConfig: pulumi.decodeOptionalObjectInput(
        map['inspectConfig'],
        GooglePrivacyDlpV2InspectConfig.fromMap,
      ),
      inspectTemplateName: pulumi.decodeOptionalInput(
        map['inspectTemplateName'],
        pulumi.decodeString,
      ),
      storageConfig: pulumi.decodeOptionalObjectInput(
        map['storageConfig'],
        GooglePrivacyDlpV2StorageConfig.fromMap,
      ),
    );
  }
}
