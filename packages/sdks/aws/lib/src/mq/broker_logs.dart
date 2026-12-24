// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BrokerLogs({
  /// Whether to enable audit logging. Only possible for `engineType` of `ActiveMQ`. Logs user management actions via JMX or ActiveMQ Web Console. Defaults to `false`.
  final pulumi.Input<bool?>? audit,

  /// Whether to enable general logging via CloudWatch. Defaults to `false`.
  final pulumi.Input<bool?>? general,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'audit': ?audit, 'general': ?general};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audit: pulumi.decodeOptionalInput(map['audit'], pulumi.decodeBool),
      general: pulumi.decodeOptionalInput(map['general'], pulumi.decodeBool),
    );
  }
}
