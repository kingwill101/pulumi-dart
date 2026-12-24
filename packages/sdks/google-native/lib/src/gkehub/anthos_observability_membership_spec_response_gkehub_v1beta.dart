// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// **Anthosobservability**: Per-Membership Feature spec.
class const AnthosObservabilityMembershipSpecResponseGkehubV1beta({
  /// Use full of metrics rather than optimized metrics. See https://cloud.google.com/anthos/clusters/docs/on-prem/1.8/concepts/logging-and-monitoring#optimized_metrics_default_metrics
  required final pulumi.Input<bool> doNotOptimizeMetrics,

  /// Enable collecting and reporting metrics and logs from user apps.
  required final pulumi.Input<bool> enableStackdriverOnApplications,

  /// the version of stackdriver operator used by this feature
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'doNotOptimizeMetrics': doNotOptimizeMetrics,
      'enableStackdriverOnApplications': enableStackdriverOnApplications,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      doNotOptimizeMetrics: pulumi.decodeInput(
        map['doNotOptimizeMetrics'],
        pulumi.decodeBool,
      ),
      enableStackdriverOnApplications: pulumi.decodeInput(
        map['enableStackdriverOnApplications'],
        pulumi.decodeBool,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
