// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServerIpv4FirewallRule({
  /// Specifies the name of the firewall rule.
  required final pulumi.Input<String> name,

  /// End of the firewall rule range as IPv4 address.
  required final pulumi.Input<String> rangeEnd,

  /// Start of the firewall rule range as IPv4 address.
  required final pulumi.Input<String> rangeStart,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'rangeEnd': rangeEnd,
      'rangeStart': rangeStart,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rangeEnd: pulumi.decodeInput(map['rangeEnd'], pulumi.decodeString),
      rangeStart: pulumi.decodeInput(map['rangeStart'], pulumi.decodeString),
    );
  }
}
