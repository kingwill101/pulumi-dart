// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCpuTuneCacheTuneCach({
  /// Sets the identifier for the cache tuning configuration related to the CPUs.
  required final pulumi.Input<double> id,

  /// Specifies the level of cache tuning being configured within the CPU tuning settings.
  required final pulumi.Input<double> level,

  /// Configures the size of the cache allocated in the CPU tuning parameters.
  required final pulumi.Input<double> size,

  /// Sets the type of cache being configured in the domain's CPU tuning settings.
  required final pulumi.Input<String> type,

  /// Specifies the unit of measurement for the configured cache size in CPU tuning.
  required final pulumi.Input<String> unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'level': level,
      'size': size,
      'type': type,
      'unit': unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeNumber),
      level: pulumi.decodeInput(map['level'], pulumi.decodeNumber),
      size: pulumi.decodeInput(map['size'], pulumi.decodeNumber),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
    );
  }
}
