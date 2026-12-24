// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the disallowed disk types.
class const DisallowedResponse({
  /// A list of disk types.
  final pulumi.Input<List<String>?>? diskTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'diskTypes': ?diskTypes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskTypes: pulumi.decodeOptionalInput(
        map['diskTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
