// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An SRV record.
class const SrvRecordResponse({
  /// The port value for this SRV record.
  final pulumi.Input<int?>? port,

  /// The priority value for this SRV record.
  final pulumi.Input<int?>? priority,

  /// The target domain name for this SRV record.
  final pulumi.Input<String?>? target,

  /// The weight value for this SRV record.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'port': ?port,
      'priority': ?priority,
      'target': ?target,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
