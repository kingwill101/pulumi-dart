// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostic_setting_metric_retention_policy.dart';

class const DiagnosticSettingMetric({
  required final pulumi.Input<String> category,
  final pulumi.Input<bool?>? enabled,
  final pulumi.Input<DiagnosticSettingMetricRetentionPolicy?>? retentionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'enabled': ?enabled,
      'retentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DiagnosticSettingMetricRetentionPolicy,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      retentionPolicy: pulumi.decodeOptionalObjectInput(
        map['retentionPolicy'],
        DiagnosticSettingMetricRetentionPolicy.fromMap,
      ),
    );
  }
}
