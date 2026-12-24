// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cmek_settings.dart';
import 'index_config.dart';

/// {@template pulumi_logging_v2_billing_account_bucket_args_doc}
/// The set of arguments for BillingAccountBucket.
/// {@endtemplate}
/// {@macro pulumi_logging_v2_billing_account_bucket_args_doc}
class const BillingAccountBucketArgs({
  /// Whether log analytics is enabled for this bucket.Once enabled, log analytics features cannot be disabled.
  final pulumi.Input<bool?>? analyticsEnabled,
  required final pulumi.Input<String> billingAccountId,

  /// Required. A client-assigned identifier such as "my-bucket". Identifiers are limited to 100 characters and can include only letters, digits, underscores, hyphens, and periods.
  required final pulumi.Input<String> bucketId,

  /// The CMEK settings of the log bucket. If present, new log entries written to this log bucket are encrypted using the CMEK key provided in this configuration. If a log bucket has CMEK settings, the CMEK settings cannot be disabled later by updating the log bucket. Changing the KMS key is allowed.
  final pulumi.Input<CmekSettings?>? cmekSettings,

  /// Describes this bucket.
  final pulumi.Input<String?>? description,

  /// A list of indexed fields and related configuration data.
  final pulumi.Input<List<IndexConfig>?>? indexConfigs,
  final pulumi.Input<String?>? location,

  /// Whether the bucket is locked.The retention period on a locked bucket cannot be changed. Locked buckets may only be deleted if they are empty.
  final pulumi.Input<bool?>? locked,

  /// Log entry field paths that are denied access in this bucket.The following fields and their children are eligible: textPayload, jsonPayload, protoPayload, httpRequest, labels, sourceLocation.Restricting a repeated field will restrict all values. Adding a parent will block all child fields. (e.g. foo.bar will block foo.bar.baz)
  final pulumi.Input<List<String>?>? restrictedFields,

  /// Logs will be retained by default for this amount of time, after which they will automatically be deleted. The minimum retention period is 1 day. If this value is set to zero at bucket creation time, the default time of 30 days will be used.
  final pulumi.Input<int?>? retentionDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticsEnabled': ?analyticsEnabled,
      'billingAccountId': billingAccountId,
      'bucketId': bucketId,
      'cmekSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CmekSettings,
            Map<String, dynamic>
          >(cmekSettings, (value) => value.toMap()),
      'description': ?description,
      'indexConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<IndexConfig>,
            List<Map<String, dynamic>>
          >(
            indexConfigs,
            (value) =>
                pulumi.Input.encodeList<IndexConfig, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'locked': ?locked,
      'restrictedFields': ?restrictedFields,
      'retentionDays': ?retentionDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyticsEnabled: pulumi.decodeOptionalInput(
        map['analyticsEnabled'],
        pulumi.decodeBool,
      ),
      billingAccountId: pulumi.decodeInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
      bucketId: pulumi.decodeInput(map['bucketId'], pulumi.decodeString),
      cmekSettings: pulumi.decodeOptionalObjectInput(
        map['cmekSettings'],
        CmekSettings.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      indexConfigs: pulumi.decodeOptionalInput(
        map['indexConfigs'],
        (value) => pulumi.decodeObjectList(value, IndexConfig.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      locked: pulumi.decodeOptionalInput(map['locked'], pulumi.decodeBool),
      restrictedFields: pulumi.decodeOptionalInput(
        map['restrictedFields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      retentionDays: pulumi.decodeOptionalInput(
        map['retentionDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
