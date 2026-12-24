// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SRVRecordRecord({
  /// The Port the service is listening on.
  required final pulumi.Input<int> port,

  /// The priority of the SRV record.
  required final pulumi.Input<int> priority,

  /// The FQDN of the service.
  required final pulumi.Input<String> target,

  /// The Weight of the SRV record.
  required final pulumi.Input<int> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'port': port,
      'priority': priority,
      'target': target,
      'weight': weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeInt),
    );
  }
}
