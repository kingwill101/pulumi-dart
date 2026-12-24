// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_deidentify_response.dart';
import 'google_privacy_dlp_v2_publish_to_pub_sub_response.dart';
import 'google_privacy_dlp_v2_save_findings_response.dart';

/// A task to execute on the completion of a job. See https://cloud.google.com/dlp/docs/concepts-actions to learn more.
class const GooglePrivacyDlpV2ActionResponse({
  /// Create a de-identified copy of the input data.
  required final pulumi.Input<GooglePrivacyDlpV2DeidentifyResponse> deidentify,

  /// Sends an email when the job completes. The email goes to IAM project owners and technical [Essential Contacts](https://cloud.google.com/resource-manager/docs/managing-notification-contacts).
  required final pulumi.Input<Map<String, dynamic>> jobNotificationEmails,

  /// Publish a notification to a Pub/Sub topic.
  required final pulumi.Input<GooglePrivacyDlpV2PublishToPubSubResponse> pubSub,

  /// Publish findings to Cloud Datahub.
  required final pulumi.Input<Map<String, dynamic>>
  publishFindingsToCloudDataCatalog,

  /// Publish summary to Cloud Security Command Center (Alpha).
  required final pulumi.Input<Map<String, dynamic>> publishSummaryToCscc,

  /// Enable Stackdriver metric dlp.googleapis.com/finding_count.
  required final pulumi.Input<Map<String, dynamic>> publishToStackdriver,

  /// Save resulting findings in a provided location.
  required final pulumi.Input<GooglePrivacyDlpV2SaveFindingsResponse>
  saveFindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deidentify':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DeidentifyResponse,
            Map<String, dynamic>
          >(deidentify, (value) => value.toMap()),
      'jobNotificationEmails': jobNotificationEmails,
      'pubSub':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2PublishToPubSubResponse,
            Map<String, dynamic>
          >(pubSub, (value) => value.toMap()),
      'publishFindingsToCloudDataCatalog': publishFindingsToCloudDataCatalog,
      'publishSummaryToCscc': publishSummaryToCscc,
      'publishToStackdriver': publishToStackdriver,
      'saveFindings':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2SaveFindingsResponse,
            Map<String, dynamic>
          >(saveFindings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deidentify: pulumi.decodeObjectInput(
        map['deidentify'],
        GooglePrivacyDlpV2DeidentifyResponse.fromMap,
      ),
      jobNotificationEmails: pulumi.decodeInput(
        map['jobNotificationEmails'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      pubSub: pulumi.decodeObjectInput(
        map['pubSub'],
        GooglePrivacyDlpV2PublishToPubSubResponse.fromMap,
      ),
      publishFindingsToCloudDataCatalog: pulumi.decodeInput(
        map['publishFindingsToCloudDataCatalog'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      publishSummaryToCscc: pulumi.decodeInput(
        map['publishSummaryToCscc'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      publishToStackdriver: pulumi.decodeInput(
        map['publishToStackdriver'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      saveFindings: pulumi.decodeObjectInput(
        map['saveFindings'],
        GooglePrivacyDlpV2SaveFindingsResponse.fromMap,
      ),
    );
  }
}
