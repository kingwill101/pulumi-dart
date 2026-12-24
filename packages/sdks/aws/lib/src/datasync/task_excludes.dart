// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TaskExcludes({
  /// The type of filter rule to apply. Valid values: `SIMPLE_PATTERN`.
  final pulumi.Input<String?>? filterType,

  /// A single filter string that consists of the patterns to exclude. The patterns are delimited by "|" (that is, a pipe), for example: `/folder1|/folder2`
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filterType': ?filterType, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterType: pulumi.decodeOptionalInput(
        map['filterType'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
