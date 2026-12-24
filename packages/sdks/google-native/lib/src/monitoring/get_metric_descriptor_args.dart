// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitoring_v3_get_metric_descriptor_args_doc}
/// Arguments for getMetricDescriptor.
/// {@endtemplate}
/// {@macro pulumi_monitoring_v3_get_metric_descriptor_args_doc}
class const GetMetricDescriptorArgs({
  required final pulumi.Input<String> metricDescriptorId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricDescriptorId': metricDescriptorId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricDescriptorId: pulumi.decodeInput(
        map['metricDescriptorId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
