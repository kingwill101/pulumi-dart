// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'microsoft_common_retention_policy.dart';

/// Part of MultiTenantDiagnosticSettings. Specifies the settings for a particular metric.
class const DiagnosticsMetricSettings({
  /// Name of a Diagnostic Metric category for a resource type this setting is applied to. To obtain the list of Diagnostic metric categories for a resource, first perform a GET diagnostic settings operation.
  final pulumi.Input<String?>? category,

  /// a value indicating whether this category is enabled.
  required final pulumi.Input<bool> enabled,

  /// the retention policy for this category.
  final pulumi.Input<MicrosoftCommonRetentionPolicy?>? retentionPolicy,

  /// the timegrain of the metric in ISO8601 format.
  final pulumi.Input<String?>? timeGrain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'enabled': enabled,
      'retentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            MicrosoftCommonRetentionPolicy,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
      'timeGrain': ?timeGrain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      retentionPolicy: pulumi.decodeOptionalObjectInput(
        map['retentionPolicy'],
        MicrosoftCommonRetentionPolicy.fromMap,
      ),
      timeGrain: pulumi.decodeOptionalInput(
        map['timeGrain'],
        pulumi.decodeString,
      ),
    );
  }
}
