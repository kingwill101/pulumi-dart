// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesMemorydevTargetAddress({
  /// Configures the base address for the target of the memory device, specifying where it starts in memory.
  final pulumi.Input<double?>? base,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'base': ?base};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      base: pulumi.decodeOptionalInput(map['base'], pulumi.decodeNumber),
    );
  }
}
