// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IPv6 Circuit Connection properties for global reach.
class const Ipv6CircuitConnectionConfig({
  /// /125 IP address space to carve out customer addresses for global reach.
  final pulumi.Input<String?>? addressPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'addressPrefix': ?addressPrefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptionalInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
