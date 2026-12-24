// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The selector expression.
class const SelectorResponse({
  /// The list of values to filter in.
  final pulumi.Input<List<String>?>? in_,

  /// The selector kind.
  final pulumi.Input<String?>? kind,

  /// The list of values to filter out.
  final pulumi.Input<List<String>?>? notIn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'in': ?in_, 'kind': ?kind, 'notIn': ?notIn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      in_: pulumi.decodeOptionalInput(
        map['in'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      notIn: pulumi.decodeOptionalInput(
        map['notIn'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
