// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCpuNumaInterconnectsBandwidth({
  /// Specifies the bandwidth allocation for cache-specific interconnects between NUMA nodes.
  final pulumi.Input<double?>? cache,

  /// Defines the initiator's bandwidth constraints for interconnecting NUMA cells.
  required final pulumi.Input<double> initiator,

  /// Configures the target's bandwidth limitations for interconnecting NUMA nodes.
  required final pulumi.Input<double> target,

  /// Indicates the type of bandwidth established for interconnecting communication.
  required final pulumi.Input<String> type,

  /// Sets the unit of measurement for the specified bandwidth in the NUMA interconnection.
  required final pulumi.Input<String> unit,

  /// Establishes the actual bandwidth value for interconnects between NUMA nodes, defined by the unit.
  required final pulumi.Input<double> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cache': ?cache,
      'initiator': initiator,
      'target': target,
      'type': type,
      'unit': unit,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cache: pulumi.decodeOptionalInput(map['cache'], pulumi.decodeNumber),
      initiator: pulumi.decodeInput(map['initiator'], pulumi.decodeNumber),
      target: pulumi.decodeInput(map['target'], pulumi.decodeNumber),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
    );
  }
}
