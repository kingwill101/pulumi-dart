// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_error_response.dart';
import 'google_privacy_dlp_v2_stored_info_type_config_response.dart';
import 'google_privacy_dlp_v2_stored_info_type_stats_response.dart';

/// Version of a StoredInfoType, including the configuration used to build it, create timestamp, and current state.
class const GooglePrivacyDlpV2StoredInfoTypeVersionResponse({
  /// StoredInfoType configuration.
  required final pulumi.Input<GooglePrivacyDlpV2StoredInfoTypeConfigResponse>
  config,

  /// Create timestamp of the version. Read-only, determined by the system when the version is created.
  required final pulumi.Input<String> createTime,

  /// Errors that occurred when creating this storedInfoType version, or anomalies detected in the storedInfoType data that render it unusable. Only the five most recent errors will be displayed, with the most recent error appearing first. For example, some of the data for stored custom dictionaries is put in the user's Cloud Storage bucket, and if this data is modified or deleted by the user or another system, the dictionary becomes invalid. If any errors occur, fix the problem indicated by the error message and use the UpdateStoredInfoType API method to create another version of the storedInfoType to continue using it, reusing the same `config` if it was not the source of the error.
  required final pulumi.Input<List<GooglePrivacyDlpV2ErrorResponse>> errors,

  /// Stored info type version state. Read-only, updated by the system during dictionary creation.
  required final pulumi.Input<String> state,

  /// Statistics about this storedInfoType version.
  required final pulumi.Input<GooglePrivacyDlpV2StoredInfoTypeStatsResponse>
  stats,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2StoredInfoTypeConfigResponse,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'createTime': createTime,
      'errors':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2ErrorResponse>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2ErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': state,
      'stats':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2StoredInfoTypeStatsResponse,
            Map<String, dynamic>
          >(stats, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        GooglePrivacyDlpV2StoredInfoTypeConfigResponse.fromMap,
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      errors: pulumi.decodeInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2ErrorResponse.fromMap,
        ),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      stats: pulumi.decodeObjectInput(
        map['stats'],
        GooglePrivacyDlpV2StoredInfoTypeStatsResponse.fromMap,
      ),
    );
  }
}
