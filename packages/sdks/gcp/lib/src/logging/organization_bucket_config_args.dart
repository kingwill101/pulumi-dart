// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_bucket_config_cmek_settings.dart';
import 'organization_bucket_config_index_config.dart';

/// {@template pulumi_logging_organization_bucket_config_organization_bucket_config_args_doc}
/// The set of arguments for OrganizationBucketConfig.
/// {@endtemplate}
/// {@macro pulumi_logging_organization_bucket_config_organization_bucket_config_args_doc}
class const OrganizationBucketConfigArgs({
  /// The name of the logging bucket. Logging automatically creates two log buckets: `_Required` and `_Default`.
  required final pulumi.Input<String> bucketId,

  /// The CMEK settings of the log bucket. If present, new log entries written to this log bucket are encrypted using the CMEK key provided in this configuration. If a log bucket has CMEK settings, the CMEK settings cannot be disabled later by updating the log bucket. Changing the KMS key is allowed.
  final pulumi.Input<OrganizationBucketConfigCmekSettings?>? cmekSettings,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Describes this bucket.
  final pulumi.Input<String?>? description,

  /// A list of indexed fields and related configuration data. Structure is documented below.
  final pulumi.Input<List<OrganizationBucketConfigIndexConfig>?>? indexConfigs,

  /// The location of the bucket. The supported locations are: "global" "us-central1"
  required final pulumi.Input<String> location,

  /// The parent resource that contains the logging bucket.
  required final pulumi.Input<String> organization,

  /// Logs will be retained by default for this amount of time, after which they will automatically be deleted. The minimum retention period is 1 day. If this value is set to zero at bucket creation time, the default time of 30 days will be used. Bucket retention can not be increased on buckets outside of projects.
  final pulumi.Input<int?>? retentionDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketId': bucketId,
      'cmekSettings':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationBucketConfigCmekSettings,
            Map<String, dynamic>
          >(cmekSettings, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'indexConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<OrganizationBucketConfigIndexConfig>,
            List<Map<String, dynamic>>
          >(
            indexConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  OrganizationBucketConfigIndexConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': location,
      'organization': organization,
      'retentionDays': ?retentionDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketId: pulumi.decodeInput(map['bucketId'], pulumi.decodeString),
      cmekSettings: pulumi.decodeOptionalObjectInput(
        map['cmekSettings'],
        OrganizationBucketConfigCmekSettings.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      indexConfigs: pulumi.decodeOptionalInput(
        map['indexConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          OrganizationBucketConfigIndexConfig.fromMap,
        ),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      retentionDays: pulumi.decodeOptionalInput(
        map['retentionDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
