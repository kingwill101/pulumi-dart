// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainFeaturesIoapic({
  /// Specifies the driver to be used for the I/O APIC feature.
  final pulumi.Input<String?>? driver,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'driver': ?driver};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      driver: pulumi.decodeOptionalInput(map['driver'], pulumi.decodeString),
    );
  }
}
