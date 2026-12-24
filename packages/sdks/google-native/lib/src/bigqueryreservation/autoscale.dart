// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Auto scaling settings.
class const Autoscale({
  /// Number of slots to be scaled when needed.
  final pulumi.Input<String?>? maxSlots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxSlots': ?maxSlots};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxSlots: pulumi.decodeOptionalInput(
        map['maxSlots'],
        pulumi.decodeString,
      ),
    );
  }
}
