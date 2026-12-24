// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBrokerLogs({
  /// Whether audit logging is enabled.
  required final pulumi.Input<bool> audit,

  /// Whether general logging is enabled.
  required final pulumi.Input<bool> general,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'audit': audit, 'general': general};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audit: pulumi.decodeInput(map['audit'], pulumi.decodeBool),
      general: pulumi.decodeInput(map['general'], pulumi.decodeBool),
    );
  }
}
