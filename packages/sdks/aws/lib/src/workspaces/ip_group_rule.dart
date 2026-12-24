// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IpGroupRule({
  /// Description of the IP rule.
  final pulumi.Input<String?>? description,

  /// IP address range, in CIDR notation, e.g., `10.0.0.0/16`.
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': ?description, 'source': source};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
    );
  }
}
