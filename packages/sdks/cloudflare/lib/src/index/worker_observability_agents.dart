// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class WorkerObservabilityAgents {
  /// Whether Agents observability is enabled for the Worker.
  final pulumi.Input<bool?>? enabled;
  /// The sampling rate for Agents observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
  final pulumi.Input<double?>? headSamplingRate;
  /// Whether Agents observability data is persisted for the Worker.
  final pulumi.Input<bool?>? persist;

  /// Creates a new [WorkerObservabilityAgents].
  /// [enabled] Whether Agents observability is enabled for the Worker.
  /// [headSamplingRate] The sampling rate for Agents observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
  /// [persist] Whether Agents observability data is persisted for the Worker.
  const WorkerObservabilityAgents({
    this.enabled,
    this.headSamplingRate,
    this.persist,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'headSamplingRate': ?headSamplingRate,
      'persist': ?persist,
    };
  }

  factory WorkerObservabilityAgents.fromMap(Map<String, dynamic> map) {
    return WorkerObservabilityAgents(
      enabled: (() { final guardedValue = map['enabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      headSamplingRate: (() { final guardedValue = map['headSamplingRate']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as num).toDouble()); })(),
      persist: (() { final guardedValue = map['persist']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
    );
  }
}
