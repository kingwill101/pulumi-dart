// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkersScriptsResultObservabilityAgents({
  /// Whether Agents observability is enabled for the Worker.
  required final pulumi.Input<bool> enabled,

  /// The sampling rate for Agents observability. From 0 to 1 (1 = 100%, 0.1 = 10%). Defaults to the root head*sampling*rate.
  required final pulumi.Input<double> headSamplingRate,

  /// Whether Agents observability data is persisted for the Worker.
  required final pulumi.Input<bool> persist,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'headSamplingRate': headSamplingRate,
      'persist': persist,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      headSamplingRate: pulumi.decodeInput(
        map['headSamplingRate'],
        pulumi.decodeNumber,
      ),
      persist: pulumi.decodeInput(map['persist'], pulumi.decodeBool),
    );
  }
}
