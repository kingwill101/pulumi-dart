// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallApplicationRuleCollectionRuleProtocol({
  /// Specify a port for the connection.
  required final pulumi.Input<int> port,

  /// Specifies the type of connection. Possible values are `Http`, `Https` and `Mssql`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'port': port, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
