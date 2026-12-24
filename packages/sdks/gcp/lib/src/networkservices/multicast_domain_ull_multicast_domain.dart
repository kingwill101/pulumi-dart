// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MulticastDomainUllMulticastDomain({
  /// The preconfigured Ultra-Low-Latency domain name.
  final pulumi.Input<String?>? preconfiguredUllDomain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'preconfiguredUllDomain': ?preconfiguredUllDomain};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preconfiguredUllDomain: pulumi.decodeOptionalInput(
        map['preconfiguredUllDomain'],
        pulumi.decodeString,
      ),
    );
  }
}
