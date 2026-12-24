// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'billing_account_sink_bigquery_options.dart';
import 'billing_account_sink_exclusion.dart';

/// Input properties used for looking up and filtering BillingAccountSink resources.
class const BillingAccountSinkState({
  /// Options that affect sinks exporting data to BigQuery. Structure documented below.
  final pulumi.Input<BillingAccountSinkBigqueryOptions?>? bigqueryOptions,

  /// The billing account exported to the sink.
  final pulumi.Input<String?>? billingAccount,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A description of this sink. The maximum length of the description is 8000 characters.
  final pulumi.Input<String?>? description,

  /// The destination of the sink (or, in other words, where logs are written to). Can be a
  /// Cloud Storage bucket, a PubSub topic, a BigQuery dataset or a Cloud Logging bucket. Examples:
  ///
  /// - `storage.googleapis.com/[GCS_BUCKET]`
  /// - `bigquery.googleapis.com/projects/[PROJECT_ID]/datasets/[DATASET]`
  /// - `pubsub.googleapis.com/projects/[PROJECT_ID]/topics/[TOPIC_ID]`
  /// - `logging.googleapis.com/projects/[PROJECT_ID]]/locations/global/buckets/[BUCKET_ID]`
  ///
  /// The writer associated with the sink must have access to write to the above resource.
  final pulumi.Input<String?>? destination,

  /// If set to True, then this sink is disabled and it does not export any log entries.
  final pulumi.Input<bool?>? disabled,

  /// Log entries that match any of the exclusion filters will not be exported. If a log entry is matched by both `filter` and one of `exclusions.filter`, it will not be exported.  Can be repeated multiple times for multiple exclusions. Structure is documented below.
  final pulumi.Input<List<BillingAccountSinkExclusion>?>? exclusions,

  /// The filter to apply when exporting logs. Only log entries that match the filter are exported.
  /// See [Advanced Log Filters](https://cloud.google.com/logging/docs/view/advanced_filters) for information on how to
  /// write a filter.
  final pulumi.Input<String?>? filter,

  /// The name of the logging sink.
  final pulumi.Input<String?>? name,

  /// The identity associated with this sink. This identity must be granted write access to the
  /// configured `destination`.
  final pulumi.Input<String?>? writerIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryOptions':
          ?pulumi.Input.mapOptionalInputValue<
            BillingAccountSinkBigqueryOptions,
            Map<String, dynamic>
          >(bigqueryOptions, (value) => value.toMap()),
      'billingAccount': ?billingAccount,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'destination': ?destination,
      'disabled': ?disabled,
      'exclusions':
          ?pulumi.Input.mapOptionalInputValue<
            List<BillingAccountSinkExclusion>,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  BillingAccountSinkExclusion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'filter': ?filter,
      'name': ?name,
      'writerIdentity': ?writerIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryOptions: pulumi.decodeOptionalObjectInput(
        map['bigqueryOptions'],
        BillingAccountSinkBigqueryOptions.fromMap,
      ),
      billingAccount: pulumi.decodeOptionalInput(
        map['billingAccount'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      exclusions: pulumi.decodeOptionalInput(
        map['exclusions'],
        (value) =>
            pulumi.decodeObjectList(value, BillingAccountSinkExclusion.fromMap),
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      writerIdentity: pulumi.decodeOptionalInput(
        map['writerIdentity'],
        pulumi.decodeString,
      ),
    );
  }
}
