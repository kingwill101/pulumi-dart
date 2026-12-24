// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesMemorydevTargetLabel({
  /// Defines the size of the memory device label.
  final pulumi.Input<double?>? size,

  /// Specifies the unit of measurement for the size of the memory device label.
  final pulumi.Input<String?>? sizeUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': ?size, 'sizeUnit': ?sizeUnit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeNumber),
      sizeUnit: pulumi.decodeOptionalInput(
        map['sizeUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
