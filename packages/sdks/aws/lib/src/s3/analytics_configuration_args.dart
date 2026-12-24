// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_configuration_filter.dart';
import 'analytics_configuration_storage_class_analysis.dart';

/// {@template pulumi_s3_analytics_configuration_analytics_configuration_args_doc}
/// The set of arguments for AnalyticsConfiguration.
/// {@endtemplate}
/// {@macro pulumi_s3_analytics_configuration_analytics_configuration_args_doc}
class const AnalyticsConfigurationArgs({
  /// Name of the bucket this analytics configuration is associated with.
  required final pulumi.Input<String> bucket,

  /// Object filtering that accepts a prefix, tags, or a logical AND of prefix and tags (documented below).
  final pulumi.Input<AnalyticsConfigurationFilter?>? filter,

  /// Unique identifier of the analytics configuration for the bucket.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration for the analytics data export (documented below).
  final pulumi.Input<AnalyticsConfigurationStorageClassAnalysis?>?
  storageClassAnalysis,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticsConfigurationFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'storageClassAnalysis':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticsConfigurationStorageClassAnalysis,
            Map<String, dynamic>
          >(storageClassAnalysis, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        AnalyticsConfigurationFilter.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      storageClassAnalysis: pulumi.decodeOptionalObjectInput(
        map['storageClassAnalysis'],
        AnalyticsConfigurationStorageClassAnalysis.fromMap,
      ),
    );
  }
}
