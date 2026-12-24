// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkersScriptObservabilityAgents({
  /// Whether Agents observability is enabled for the Worker.
  final pulumi.Input<bool?>? enabled,

  /// The sampling rate for Agents observability. From 0 to 1 (1 = 100%, 0.1 = 10%). Defaults to the root head*sampling*rate.
  final pulumi.Input<double?>? headSamplingRate,

  /// Whether Agents observability data is persisted for the Worker.
  final pulumi.Input<bool?>? persist,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'headSamplingRate': ?headSamplingRate,
      'persist': ?persist,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      headSamplingRate: pulumi.decodeOptionalInput(
        map['headSamplingRate'],
        pulumi.decodeNumber,
      ),
      persist: pulumi.decodeOptionalInput(map['persist'], pulumi.decodeBool),
    );
  }
}
