// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainFeaturesApic({
  /// Determines the EOI (End of Interrupt) behavior for APIC, allowing customization of how interrupts are acknowledged.
  final pulumi.Input<String?>? eoi,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'eoi': ?eoi};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eoi: pulumi.decodeOptionalInput(map['eoi'], pulumi.decodeString),
    );
  }
}
