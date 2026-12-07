// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetWorkersResultPreviewsBaseConfigObservabilityAgents {
  /// Whether Agents observability is enabled for the Worker.
  final pulumi.Input<bool> enabled;
  /// The sampling rate for Agents observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
  final pulumi.Input<double> headSamplingRate;
  /// Whether Agents observability data is persisted for the Worker.
  final pulumi.Input<bool> persist;

  /// Creates a new [GetWorkersResultPreviewsBaseConfigObservabilityAgents].
  /// [enabled] Whether Agents observability is enabled for the Worker.
  /// [headSamplingRate] The sampling rate for Agents observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
  /// [persist] Whether Agents observability data is persisted for the Worker.
  const GetWorkersResultPreviewsBaseConfigObservabilityAgents({
    required this.enabled,
    required this.headSamplingRate,
    required this.persist,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'headSamplingRate': headSamplingRate,
      'persist': persist,
    };
  }

  factory GetWorkersResultPreviewsBaseConfigObservabilityAgents.fromMap(Map<String, dynamic> map) {
    return GetWorkersResultPreviewsBaseConfigObservabilityAgents(
      enabled: pulumi.Input.fromValue(map['enabled'] as bool),
      headSamplingRate: pulumi.Input.fromValue((map['headSamplingRate'] as num).toDouble()),
      persist: pulumi.Input.fromValue(map['persist'] as bool),
    );
  }
}
