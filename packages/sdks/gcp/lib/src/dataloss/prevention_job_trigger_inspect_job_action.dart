// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_job_trigger_inspect_job_action_deidentify.dart';
import 'prevention_job_trigger_inspect_job_action_pub_sub.dart';
import 'prevention_job_trigger_inspect_job_action_save_findings.dart';

class const PreventionJobTriggerInspectJobAction({
  /// Create a de-identified copy of the requested table or files.
  /// Structure is documented below.
  final pulumi.Input<PreventionJobTriggerInspectJobActionDeidentify?>?
  deidentify,

  /// Sends an email when the job completes. The email goes to IAM project owners and technical Essential Contacts.
  final pulumi.Input<Map<String, dynamic>?>? jobNotificationEmails,

  /// Publish a message into a given Pub/Sub topic when the job completes.
  /// Structure is documented below.
  final pulumi.Input<PreventionJobTriggerInspectJobActionPubSub?>? pubSub,

  /// Publish findings of a DlpJob as an aspect to Dataplex Universal Catalog.
  final pulumi.Input<Map<String, dynamic>?>? publishFindingsToDataplexCatalog,

  /// Publish the result summary of a DlpJob to the Cloud Security Command Center.
  final pulumi.Input<Map<String, dynamic>?>? publishSummaryToCscc,

  /// Enable Stackdriver metric dlp.googleapis.com/findingCount.
  final pulumi.Input<Map<String, dynamic>?>? publishToStackdriver,

  /// If set, the detailed findings will be persisted to the specified OutputStorageConfig. Only a single instance of this action can be specified. Compatible with: Inspect, Risk
  /// Structure is documented below.
  final pulumi.Input<PreventionJobTriggerInspectJobActionSaveFindings?>?
  saveFindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deidentify':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionJobTriggerInspectJobActionDeidentify,
            Map<String, dynamic>
          >(deidentify, (value) => value.toMap()),
      'jobNotificationEmails': ?jobNotificationEmails,
      'pubSub':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionJobTriggerInspectJobActionPubSub,
            Map<String, dynamic>
          >(pubSub, (value) => value.toMap()),
      'publishFindingsToDataplexCatalog': ?publishFindingsToDataplexCatalog,
      'publishSummaryToCscc': ?publishSummaryToCscc,
      'publishToStackdriver': ?publishToStackdriver,
      'saveFindings':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionJobTriggerInspectJobActionSaveFindings,
            Map<String, dynamic>
          >(saveFindings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deidentify: pulumi.decodeOptionalObjectInput(
        map['deidentify'],
        PreventionJobTriggerInspectJobActionDeidentify.fromMap,
      ),
      jobNotificationEmails: pulumi.decodeOptionalInput(
        map['jobNotificationEmails'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      pubSub: pulumi.decodeOptionalObjectInput(
        map['pubSub'],
        PreventionJobTriggerInspectJobActionPubSub.fromMap,
      ),
      publishFindingsToDataplexCatalog: pulumi.decodeOptionalInput(
        map['publishFindingsToDataplexCatalog'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      publishSummaryToCscc: pulumi.decodeOptionalInput(
        map['publishSummaryToCscc'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      publishToStackdriver: pulumi.decodeOptionalInput(
        map['publishToStackdriver'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      saveFindings: pulumi.decodeOptionalObjectInput(
        map['saveFindings'],
        PreventionJobTriggerInspectJobActionSaveFindings.fromMap,
      ),
    );
  }
}
