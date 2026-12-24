// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of TCPFlagField
class const TCPFlagFieldResponse({
  /// Property flags
  final pulumi.Input<List<String>?>? flags,

  /// Property masks
  final pulumi.Input<List<String>?>? masks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'flags': ?flags, 'masks': ?masks};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flags: pulumi.decodeOptionalInput(
        map['flags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      masks: pulumi.decodeOptionalInput(
        map['masks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
