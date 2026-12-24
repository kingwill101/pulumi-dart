// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A CAA record.
class const CaaRecordResponse({
  /// The flags for this CAA record as an integer between 0 and 255.
  final pulumi.Input<int?>? flags,

  /// The tag for this CAA record.
  final pulumi.Input<String?>? tag,

  /// The value for this CAA record.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'flags': ?flags, 'tag': ?tag, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flags: pulumi.decodeOptionalInput(map['flags'], pulumi.decodeInt),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
