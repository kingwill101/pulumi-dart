// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_metrics_configuration_metric_selection.dart';

/// {@template pulumi_cloudwatch_resource_metrics_configuration_resource_metrics_configuration_args_doc}
/// The set of arguments for ResourceMetricsConfiguration.
/// {@endtemplate}
/// {@macro pulumi_cloudwatch_resource_metrics_configuration_resource_metrics_configuration_args_doc}
class const ResourceMetricsConfigurationArgs({
  /// Configuration block that limits which metrics CloudWatch collects. At most one block is supported. When omitted, CloudWatch collects all available detailed metrics for the resource. See `metricSelection` below.
  final pulumi.Input<ResourceMetricsConfigurationMetricSelection?>?
  metricSelection,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the AWS resource to enable detailed monitoring for. Changing this forces a new resource to be created.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricSelection':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceMetricsConfigurationMetricSelection,
            Map<String, dynamic>
          >(metricSelection, (value) => value.toMap()),
      'region': ?region,
      'resourceArn': resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricSelection: pulumi.decodeOptionalObjectInput(
        map['metricSelection'],
        ResourceMetricsConfigurationMetricSelection.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
    );
  }
}
