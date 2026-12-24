// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetForwardingRulesRuleServiceDirectoryRegistration({
  /// Service Directory namespace to register the forwarding rule under.
  required final pulumi.Input<String> namespace,

  /// Service Directory service to register the forwarding rule under.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'namespace': namespace, 'service': service};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
