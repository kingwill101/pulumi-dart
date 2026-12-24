// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_intelligent_tiering_configuration_filter.dart';
import 'bucket_intelligent_tiering_configuration_tiering.dart';

/// {@template pulumi_s3_bucket_intelligent_tiering_configuration_bucket_intelligent_tiering_configuration_args_doc}
/// The set of arguments for BucketIntelligentTieringConfiguration.
/// {@endtemplate}
/// {@macro pulumi_s3_bucket_intelligent_tiering_configuration_bucket_intelligent_tiering_configuration_args_doc}
class const BucketIntelligentTieringConfigurationArgs({
  /// Name of the bucket this intelligent tiering configuration is associated with.
  required final pulumi.Input<String> bucket,

  /// Bucket filter. The configuration only includes objects that meet the filter's criteria. See `filter` Block below.
  final pulumi.Input<BucketIntelligentTieringConfigurationFilter?>? filter,

  /// Unique name used to identify the S3 Intelligent-Tiering configuration for the bucket.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the configuration. Valid values: `Enabled`, `Disabled`.
  final pulumi.Input<String?>? status,

  /// S3 Intelligent-Tiering storage class tiers of the configuration. See `tiering` Block below.
  required final pulumi.Input<
    List<BucketIntelligentTieringConfigurationTiering>
  >
  tierings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            BucketIntelligentTieringConfigurationFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'status': ?status,
      'tierings':
          pulumi.Input.mapInputValue<
            List<BucketIntelligentTieringConfigurationTiering>,
            List<Map<String, dynamic>>
          >(
            tierings,
            (value) =>
                pulumi.Input.encodeList<
                  BucketIntelligentTieringConfigurationTiering,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        BucketIntelligentTieringConfigurationFilter.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tierings: pulumi.decodeInput(
        map['tierings'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketIntelligentTieringConfigurationTiering.fromMap,
        ),
      ),
    );
  }
}
