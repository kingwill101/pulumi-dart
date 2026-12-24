// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ForwardingRuleServiceDirectoryRegistrations({
  /// Service Directory namespace to register the forwarding rule under.
  final pulumi.Input<String?>? namespace,

  /// Service Directory service to register the forwarding rule under.
  final pulumi.Input<String?>? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'namespace': ?namespace, 'service': ?service};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
    );
  }
}
