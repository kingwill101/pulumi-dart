// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCpuNumaInterconnectsLatency({
  /// Sets latency configurations specifically related to cache interconnections in the NUMA setup.
  final pulumi.Input<double?>? cache,

  /// Configures the latency attributes for the initiator in NUMA interconnections.
  required final pulumi.Input<double> initiator,

  /// Defines the latency settings for the target in interconnects between NUMA cells.
  required final pulumi.Input<double> target,

  /// Indicates the type of latency being configured for NUMA interconnections.
  required final pulumi.Input<String> type,

  /// Sets the actual latency value for NUMA interconnecting communication, defined by the type.
  required final pulumi.Input<double> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cache': ?cache,
      'initiator': initiator,
      'target': target,
      'type': type,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cache: pulumi.decodeOptionalInput(map['cache'], pulumi.decodeNumber),
      initiator: pulumi.decodeInput(map['initiator'], pulumi.decodeNumber),
      target: pulumi.decodeInput(map['target'], pulumi.decodeNumber),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
    );
  }
}
